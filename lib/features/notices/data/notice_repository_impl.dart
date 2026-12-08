import 'package:dio/dio.dart';

import '../domain/notice_exception.dart';
import '../domain/notice_feed.dart';
import '../domain/notice_repository.dart';
import 'models/notice_dto.dart';

/// Talks to the (mock) API through Dio and maps every failure to a
/// [NoticeException], so the layers above never see Dio types.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      return NoticeFeedDto.fromJson(response.data!).toDomain();
    } on DioException catch (e) {
      throw NoticeLoadException(offline: _isOffline(e));
    } on Object {
      // Bad JSON shape and similar: still a friendly load error.
      throw const NoticeLoadException(offline: false);
    }
  }

  @override
  Future<void> markRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    } on DioException {
      throw const NoticeSaveException();
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data?['updated'] as int?) ?? 0;
    } on DioException {
      throw const NoticeSaveException();
    }
  }

  bool _isOffline(DioException e) =>
      e.type == DioExceptionType.connectionError ||
      e.type == DioExceptionType.connectionTimeout;
}
