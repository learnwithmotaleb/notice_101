import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_category.dart';
import '../../domain/notice_exception.dart';
import '../../domain/notice_repository.dart';
import 'notice_board_state.dart';

part 'notice_board_controller.g.dart';

/// All notice-board behaviour lives here. The screen only renders the state
/// and calls these methods.
///
/// Saves are optimistic: the UI changes first, then the API is called. If the
/// save fails, exactly that change is undone and a [NoticeBoardEvent] asks
/// the screen to show a snackbar with Retry.
@Riverpod(keepAlive: true)
class NoticeBoardController extends _$NoticeBoardController {
  int _eventCounter = 0;

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<NoticeBoardState> build() {
    ref.watch(noticeRepositoryProvider); // rebuild if the repository changes
    return _load();
  }

  Future<NoticeBoardState> _load() async {
    final feed = await _repository.fetchNotices();
    return NoticeBoardState(notices: feed.notices, serverTime: feed.serverTime);
  }

  NoticeBoardState? get _current => state.value;

  void _emit(NoticeBoardState next) => state = AsyncData(next);

  // ---------------------------------------------------------------- loading

  /// Full reload: shows the skeleton again. Used by Retry on the error view.
  Future<void> reload() async {
    state = const AsyncLoading();
    final next = await AsyncValue.guard(_load);
    if (ref.mounted) state = next;
  }

  /// Pull to refresh: keeps the current list on screen while loading. If it
  /// fails, the list stays and a snackbar says so.
  Future<void> refresh() async {
    if (_current == null) return reload();
    try {
      final feed = await _repository.fetchNotices();
      if (!ref.mounted) return;
      final latest = _current!;
      _emit(
        latest.copyWith(
          // A save still in flight wins over what the server sent.
          notices: [
            for (final n in feed.notices)
              latest.pendingIds.contains(n.id)
                  ? n.copyWith(isRead: _byId(latest, n.id)?.isRead ?? n.isRead)
                  : n,
          ],
          serverTime: feed.serverTime,
          keepVisibleIds: const {},
        ),
      );
    } on NoticeException {
      if (!ref.mounted) return;
      _emitEvent(NoticeBoardEventKind.refreshFailed);
    }
  }

  // -------------------------------------------------------------- filtering

  void setReadFilter(ReadFilter filter) {
    final s = _current;
    if (s == null || s.readFilter == filter) return;
    _emit(s.copyWith(readFilter: filter, keepVisibleIds: const {}));
  }

  /// Tapping the selected category again clears it.
  void toggleCategory(NoticeCategory category) {
    final s = _current;
    if (s == null) return;
    _emit(
      s.copyWith(
        category: s.category == category ? null : category,
        keepVisibleIds: const {},
      ),
    );
  }

  // ------------------------------------------------------- open / mark read

  /// Tap on a card: open or close it in place. Opening an unread notice marks
  /// it read straight away.
  Future<void> toggle(String id) async {
    final s = _current;
    if (s == null) return;
    final opening = !s.expandedIds.contains(id);
    _emit(
      s.copyWith(
        expandedIds: opening
            ? {...s.expandedIds, id}
            : ({...s.expandedIds}..remove(id)),
      ),
    );
    if (opening) await markRead(id);
  }

  /// Optimistic mark-as-read with rollback.
  Future<void> markRead(String id) async {
    final s = _current;
    final notice = s == null ? null : _byId(s, id);
    // Double-tap guard: nothing to do if already read or already saving.
    if (s == null || notice == null || notice.isRead) return;
    if (s.pendingIds.contains(id)) return;

    _emit(
      s.copyWith(
        notices: _withRead(s.notices, {id}, read: true),
        pendingIds: {...s.pendingIds, id},
        keepVisibleIds: s.readFilter == ReadFilter.unread
            ? {...s.keepVisibleIds, id}
            : s.keepVisibleIds,
      ),
    );

    try {
      await _repository.markRead(id);
      if (!ref.mounted) return;
      final latest = _current!;
      _emit(latest.copyWith(pendingIds: {...latest.pendingIds}..remove(id)));
    } on NoticeException {
      if (!ref.mounted) return;
      final latest = _current!;
      _emit(
        latest.copyWith(
          notices: _withRead(latest.notices, {id}, read: false),
          pendingIds: {...latest.pendingIds}..remove(id),
          event: _nextEvent(NoticeBoardEventKind.markReadFailed, id),
        ),
      );
    }
  }

  /// Optimistic "Mark all read" with rollback of exactly the notices it
  /// changed.
  Future<void> markAllRead() async {
    final s = _current;
    if (s == null || !s.canMarkAllRead) return;

    final changed = {
      for (final n in s.notices)
        if (!n.isRead && !s.pendingIds.contains(n.id)) n.id,
    };
    if (changed.isEmpty) return;

    _emit(
      s.copyWith(
        notices: _withRead(s.notices, changed, read: true),
        pendingIds: {...s.pendingIds, ...changed},
        markAllInFlight: true,
      ),
    );

    try {
      await _repository.markAllRead();
      if (!ref.mounted) return;
      final latest = _current!;
      _emit(
        latest.copyWith(
          pendingIds: latest.pendingIds.difference(changed),
          markAllInFlight: false,
        ),
      );
    } on NoticeException {
      if (!ref.mounted) return;
      final latest = _current!;
      _emit(
        latest.copyWith(
          notices: _withRead(latest.notices, changed, read: false),
          pendingIds: latest.pendingIds.difference(changed),
          markAllInFlight: false,
          event: _nextEvent(NoticeBoardEventKind.markAllFailed),
        ),
      );
    }
  }

  /// Snackbar Retry: repeats whatever failed.
  Future<void> retry(NoticeBoardEvent event) {
    return switch (event.kind) {
      NoticeBoardEventKind.markReadFailed => markRead(event.noticeId!),
      NoticeBoardEventKind.markAllFailed => markAllRead(),
      NoticeBoardEventKind.refreshFailed => refresh(),
    };
  }

  // ---------------------------------------------------------------- helpers

  Notice? _byId(NoticeBoardState s, String id) {
    for (final n in s.notices) {
      if (n.id == id) return n;
    }
    return null;
  }

  List<Notice> _withRead(
    List<Notice> notices,
    Set<String> ids, {
    required bool read,
  }) {
    return [
      for (final n in notices)
        ids.contains(n.id) ? n.copyWith(isRead: read) : n,
    ];
  }

  NoticeBoardEvent _nextEvent(NoticeBoardEventKind kind, [String? noticeId]) =>
      NoticeBoardEvent(id: ++_eventCounter, kind: kind, noticeId: noticeId);

  void _emitEvent(NoticeBoardEventKind kind) {
    final s = _current;
    if (s != null) _emit(s.copyWith(event: _nextEvent(kind)));
  }
}
