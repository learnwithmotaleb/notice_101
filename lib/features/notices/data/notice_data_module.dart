import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/debug/debug_switches.dart';
import '../domain/notice_repository.dart';
import 'mock/notice_mock_adapter.dart';
import 'mock/notice_mock_server.dart';
import 'mock/read_flags_store.dart';
import 'notice_repository_impl.dart';

const mockNoticesAsset = 'assets/mock/notices.json';

/// Wires the data layer together. Called once from `main.dart`, which is the
/// only place outside `data/` that knows this layer exists.
NoticeRepository createNoticeRepository({
  required SharedPreferences prefs,
  required DebugSwitches switches,
}) {
  final server = NoticeMockServer(
    store: ReadFlagsStore(prefs),
    loadSeed: () => rootBundle.loadString(mockNoticesAsset),
  );
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = NoticeMockAdapter(server: server, switches: switches);
  return NoticeRepositoryImpl(dio);
}
