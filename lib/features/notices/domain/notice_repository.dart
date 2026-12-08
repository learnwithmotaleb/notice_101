import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice_feed.dart';

part 'notice_repository.g.dart';

/// The contract the presentation layer talks to.
///
/// The real implementation lives in the data layer and is plugged in from
/// `main.dart` with a provider override. That is how screens and controllers
/// use notices without ever importing the data layer.
abstract interface class NoticeRepository {
  /// GET /notices, or GET /notices?filter=unread when [unreadOnly] is true.
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false});

  /// POST /notices/{id}/read
  Future<void> markRead(String id);

  /// POST /notices/read-all. Returns how many notices changed.
  Future<int> markAllRead();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in main.dart or in a test.',
  );
}
