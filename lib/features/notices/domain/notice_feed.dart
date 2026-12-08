import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice.dart';

part 'notice_feed.freezed.dart';

/// What one GET /notices call returns: the notices plus the server's clock,
/// so "Today" and "Yesterday" are worked out against the server, not the
/// phone.
@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;
}
