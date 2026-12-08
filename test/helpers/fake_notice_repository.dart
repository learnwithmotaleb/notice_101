import 'dart:async';

import 'package:notice_101/features/notices/domain/notice.dart';
import 'package:notice_101/features/notices/domain/notice_category.dart';
import 'package:notice_101/features/notices/domain/notice_exception.dart';
import 'package:notice_101/features/notices/domain/notice_feed.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';

final testServerTime = DateTime(2026, 12, 9, 12);

Notice testNotice(String id, {bool read = false, NoticeCategory? category}) =>
    Notice(
      id: id,
      category: category ?? NoticeCategory.general,
      titleEn: 'Title $id',
      titleBn: 'শিরোনাম $id',
      bodyEn: 'Body of $id',
      bodyBn: 'বিবরণ $id',
      publishedAt: testServerTime.subtract(const Duration(hours: 1)),
      isRead: read,
    );

/// In-memory [NoticeRepository] for controller and widget tests.
class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);

  List<Notice> notices;
  bool failLoad = false;
  bool failSave = false;
  int markReadCalls = 0;
  int markAllCalls = 0;

  /// When set, saves wait for this to complete (to test "in flight").
  Completer<void>? saveGate;

  /// When set, loads wait for this to complete (to see the skeleton).
  Completer<void>? loadGate;

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) async {
    await loadGate?.future;
    if (failLoad) throw const NoticeLoadException(offline: true);
    return NoticeFeed(
      serverTime: testServerTime,
      notices: [
        for (final n in notices)
          if (!unreadOnly || !n.isRead) n,
      ],
    );
  }

  @override
  Future<void> markRead(String id) async {
    markReadCalls++;
    await saveGate?.future;
    if (failSave) throw const NoticeSaveException();
    notices = [
      for (final n in notices) n.id == id ? n.copyWith(isRead: true) : n,
    ];
  }

  @override
  Future<int> markAllRead() async {
    markAllCalls++;
    await saveGate?.future;
    if (failSave) throw const NoticeSaveException();
    final count = notices.where((n) => !n.isRead).length;
    notices = [for (final n in notices) n.copyWith(isRead: true)];
    return count;
  }
}
