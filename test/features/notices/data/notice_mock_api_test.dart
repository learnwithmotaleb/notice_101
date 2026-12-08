import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/debug_switches.dart';
import 'package:notice_101/features/notices/data/mock/notice_mock_adapter.dart';
import 'package:notice_101/features/notices/data/mock/notice_mock_server.dart';
import 'package:notice_101/features/notices/data/mock/read_flags_store.dart';
import 'package:notice_101/features/notices/data/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/notice_exception.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Exercises the whole data layer: repository -> Dio -> mock adapter ->
/// mock server -> local storage, with the delays set to zero.
void main() {
  late SharedPreferences prefs;
  late DebugSwitches switches;
  late bool online;

  final seed = File('assets/mock/notices.json').readAsStringSync();

  NoticeRepositoryImpl buildRepository() {
    final server = NoticeMockServer(
      store: ReadFlagsStore(prefs),
      loadSeed: () async => seed,
      clock: () => DateTime(2026, 12, 9, 21),
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.test'))
      ..httpClientAdapter = NoticeMockAdapter(
        server: server,
        switches: switches,
        loadDelay: Duration.zero,
        saveDelay: Duration.zero,
        hasInternet: () async => online,
      );
    return NoticeRepositoryImpl(dio);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    switches = DebugSwitches();
    online = true;
  });

  test('GET /notices returns all 12 notices, newest first', () async {
    final feed = await buildRepository().fetchNotices();
    expect(feed.notices, hasLength(12));
    expect(feed.serverTime, DateTime(2026, 12, 9, 21));
    final times = feed.notices.map((n) => n.publishedAt).toList();
    expect(times, [...times]..sort((a, b) => b.compareTo(a)));
  });

  test('GET /notices?filter=unread returns only unread notices', () async {
    final feed = await buildRepository().fetchNotices(unreadOnly: true);
    expect(feed.notices, isNotEmpty);
    expect(feed.notices.every((n) => !n.isRead), isTrue);
  });

  test('a successful read shows up in the next GET', () async {
    final repo = buildRepository();
    await repo.markRead('n_001');
    final feed = await repo.fetchNotices();
    expect(feed.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
  });

  test('read flags survive a restart (new server, same storage)', () async {
    await buildRepository().markRead('n_003');
    final afterRestart = await buildRepository().fetchNotices();
    expect(
      afterRestart.notices.firstWhere((n) => n.id == 'n_003').isRead,
      isTrue,
    );
  });

  test('read-all marks everything and returns the count', () async {
    final repo = buildRepository();
    final unread = (await repo.fetchNotices(unreadOnly: true)).notices.length;
    expect(await repo.markAllRead(), unread);
    expect((await repo.fetchNotices(unreadOnly: true)).notices, isEmpty);
  });

  test('debug switch fails the next load once, then recovers', () async {
    final repo = buildRepository();
    switches.failNextLoad = true;
    await expectLater(
      repo.fetchNotices(),
      throwsA(
        isA<NoticeLoadException>().having((e) => e.offline, 'offline', false),
      ),
    );
    expect(switches.failNextLoad, isFalse);
    expect((await repo.fetchNotices()).notices, hasLength(12));
  });

  test('debug switch fails the next save once and nothing is saved', () async {
    final repo = buildRepository();
    switches.failNextSave = true;
    await expectLater(
      repo.markRead('n_001'),
      throwsA(isA<NoticeSaveException>()),
    );
    final feed = await repo.fetchNotices();
    expect(feed.notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
  });

  test('no internet gives an offline load error', () async {
    online = false;
    await expectLater(
      buildRepository().fetchNotices(),
      throwsA(
        isA<NoticeLoadException>().having((e) => e.offline, 'offline', true),
      ),
    );
  });

  test('no notice is dated in the future', () async {
    final feed = await buildRepository().fetchNotices();
    expect(
      feed.notices.every((n) => !n.publishedAt.isAfter(feed.serverTime)),
      isTrue,
    );
  });
}
