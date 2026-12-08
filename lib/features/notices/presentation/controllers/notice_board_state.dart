import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_category.dart';

part 'notice_board_state.freezed.dart';

enum ReadFilter { all, unread }

enum NoticeBoardEventKind { markReadFailed, markAllFailed, refreshFailed }

/// A one-off message for the screen (shown as a snackbar). [id] changes every
/// time, so the same failure twice still shows twice.
@freezed
abstract class NoticeBoardEvent with _$NoticeBoardEvent {
  const factory NoticeBoardEvent({
    required int id,
    required NoticeBoardEventKind kind,
    String? noticeId,
  }) = _NoticeBoardEvent;
}

/// Everything the notice screen shows once the first load has finished.
@freezed
abstract class NoticeBoardState with _$NoticeBoardState {
  const factory NoticeBoardState({
    required List<Notice> notices,
    required DateTime serverTime,
    @Default(ReadFilter.all) ReadFilter readFilter,
    NoticeCategory? category,

    /// Cards that are open (expanded in place).
    @Default(<String>{}) Set<String> expandedIds,

    /// Notices with a save in flight. Used to ignore double taps.
    @Default(<String>{}) Set<String> pendingIds,

    /// True while "Mark all read" is saving.
    @Default(false) bool markAllInFlight,

    /// Notices read while the Unread filter is on. They stay visible (faded)
    /// until the filter changes, so the list doesn't jump under the finger.
    @Default(<String>{}) Set<String> keepVisibleIds,
    NoticeBoardEvent? event,
  }) = _NoticeBoardState;

  const NoticeBoardState._();

  int get unreadCount => notices.where((n) => !n.isRead).length;

  /// Notices after the read filter and category filter are applied.
  List<Notice> get visibleNotices => notices.where((n) {
    final readOk =
        readFilter == ReadFilter.all ||
        !n.isRead ||
        keepVisibleIds.contains(n.id);
    final categoryOk = category == null || n.category == category;
    return readOk && categoryOk;
  }).toList();

  bool get canMarkAllRead => unreadCount > 0 && !markAllInFlight;
}
