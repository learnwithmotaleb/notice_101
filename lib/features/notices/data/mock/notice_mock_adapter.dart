import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/debug/debug_switches.dart';
import 'notice_mock_server.dart';

/// A Dio [HttpClientAdapter] that answers requests from [NoticeMockServer]
/// instead of the network. The app talks to it through a normal [Dio], so
/// swapping in a real backend later only means removing this adapter.
///
/// | Call                        | Delay      |
/// |-----------------------------|------------|
/// | GET  /notices               | [loadDelay] (5 s, as the brief asks)  |
/// | GET  /notices?filter=unread | [loadDelay] |
/// | POST /notices/{id}/read     | [saveDelay] (about half a second) |
/// | POST /notices/read-all      | [saveDelay] |
///
/// Failures happen only when there is no internet connection or when a
/// [DebugSwitches] switch is armed. Nothing fails at random.
class NoticeMockAdapter implements HttpClientAdapter {
  NoticeMockAdapter({
    required this._server,
    required this._switches,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 500),
    Future<bool> Function()? hasInternet,
  }) : _hasInternet = hasInternet ?? _lookupInternet;

  final NoticeMockServer _server;
  final DebugSwitches _switches;
  final Duration loadDelay;
  final Duration saveDelay;
  final Future<bool> Function() _hasInternet;

  static final _markReadPath = RegExp(r'^/notices/([^/]+)/read$');

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';
    await Future<void>.delayed(isLoad ? loadDelay : saveDelay);

    // Turning off Wi-Fi / mobile data shows the real error state.
    if (!await _hasInternet()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    final armed = isLoad
        ? _switches.consumeLoadFailure()
        : _switches.consumeSaveFailure();
    if (armed) {
      return _json({'message': 'Simulated failure (debug switch)'}, 500);
    }

    final path = options.uri.path;
    try {
      if (options.method == 'GET' && path == '/notices') {
        final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
        return _json(await _server.getNotices(unreadOnly: unreadOnly));
      }
      if (options.method == 'POST' && path == '/notices/read-all') {
        return _json(await _server.markAllRead());
      }
      final match = _markReadPath.firstMatch(path);
      if (options.method == 'POST' && match != null) {
        return _json(await _server.markRead(match.group(1)!));
      }
    } on MockNotFoundException catch (e) {
      return _json({'message': 'Notice ${e.id} not found'}, 404);
    }
    return _json({'message': 'No mock route for ${options.method} $path'}, 404);
  }

  @override
  void close({bool force = false}) {}

  ResponseBody _json(Object body, [int status = 200]) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  static Future<bool> _lookupInternet() async {
    try {
      final result = await InternetAddress.lookup('example.com')
          .timeout(const Duration(seconds: 3));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on Exception {
      return false;
    }
  }
}
