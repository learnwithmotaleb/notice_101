import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/notice_category.dart';
import 'package:notice_101/features/notices/domain/notice_exception.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_board_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_board_state.dart';

import '../../../helpers/fake_notice_repository.dart';

void main() {
  late FakeNoticeRepository repo;
  late ProviderContainer container;

  NoticeBoardController controller() =>
      container.read(noticeBoardControllerProvider.notifier);
  NoticeBoardState state() =>
      container.read(noticeBoardControllerProvider).requireValue;

  setUp(() async {
    repo = FakeNoticeRepository([
      testNotice('a'),
      testNotice('b'),
      testNotice('c', read: true, category: NoticeCategory.exams),
    ]);
    container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    await container.read(noticeBoardControllerProvider.future);
  });

  test(
    'opening an unread notice expands it and marks it read at once',
    () async {
      repo.saveGate = Completer<void>();
      final done = controller().toggle('a');

      // Before the save finishes: already read, open, and the count went down.
      expect(state().expandedIds, contains('a'));
      expect(state().notices.first.isRead, isTrue);
      expect(state().unreadCount, 1);
      expect(state().pendingIds, contains('a'));

      repo.saveGate!.complete();
      await done;
      expect(state().pendingIds, isEmpty);
      expect(state().event, isNull);
    },
  );

  test('a failed save rolls back and asks for a snackbar', () async {
    repo.failSave = true;
    await controller().toggle('a');

    expect(state().notices.first.isRead, isFalse);
    expect(state().unreadCount, 2);
    expect(state().expandedIds, contains('a')); // stays open
    expect(state().event?.kind, NoticeBoardEventKind.markReadFailed);
    expect(state().event?.noticeId, 'a');
  });

  test('Retry after a failed save marks it read', () async {
    repo.failSave = true;
    await controller().markRead('a');
    final event = state().event!;

    repo.failSave = false;
    await controller().retry(event);
    expect(state().notices.first.isRead, isTrue);
  });

  test('double taps send only one save', () async {
    repo.saveGate = Completer<void>();
    final first = controller().markRead('a');
    final second = controller().markRead('a');
    repo.saveGate!.complete();
    await Future.wait([first, second]);
    expect(repo.markReadCalls, 1);
  });

  test('mark all read is optimistic and guarded against double taps', () async {
    repo.saveGate = Completer<void>();
    final first = controller().markAllRead();
    expect(state().unreadCount, 0);
    expect(state().canMarkAllRead, isFalse);
    final second = controller().markAllRead();
    repo.saveGate!.complete();
    await Future.wait([first, second]);
    expect(repo.markAllCalls, 1);
  });

  test(
    'failed mark all read restores exactly the notices it changed',
    () async {
      repo.failSave = true;
      await controller().markAllRead();
      expect(state().notices.map((n) => n.isRead), [false, false, true]);
      expect(state().event?.kind, NoticeBoardEventKind.markAllFailed);
      expect(state().canMarkAllRead, isTrue);
    },
  );

  test(
    'unread filter keeps a just-read notice until the filter changes',
    () async {
      controller().setReadFilter(ReadFilter.unread);
      await controller().toggle('a');
      expect(state().visibleNotices.map((n) => n.id), ['a', 'b']);

      controller().setReadFilter(ReadFilter.all);
      controller().setReadFilter(ReadFilter.unread);
      expect(state().visibleNotices.map((n) => n.id), ['b']);
    },
  );

  test('unread filter is empty once everything is read', () async {
    controller().setReadFilter(ReadFilter.unread);
    await controller().markAllRead();
    expect(state().visibleNotices, isEmpty);
  });

  test('category chip filters and toggles off', () {
    controller().toggleCategory(NoticeCategory.exams);
    expect(state().visibleNotices.map((n) => n.id), ['c']);
    controller().toggleCategory(NoticeCategory.exams);
    expect(state().visibleNotices, hasLength(3));
  });

  test('a failed refresh keeps the list and asks for a snackbar', () async {
    repo.failLoad = true;
    await controller().refresh();
    expect(state().notices, hasLength(3));
    expect(state().event?.kind, NoticeBoardEventKind.refreshFailed);
  });

  test(
    'reload after a failure goes to the error state, then recovers',
    () async {
      repo.failLoad = true;
      await controller().reload();
      final failed = container.read(noticeBoardControllerProvider);
      expect(failed.hasError, isTrue);
      expect(failed.error, isA<NoticeLoadException>());

      repo.failLoad = false;
      await controller().reload();
      expect(state().notices, hasLength(3));
    },
  );
}
