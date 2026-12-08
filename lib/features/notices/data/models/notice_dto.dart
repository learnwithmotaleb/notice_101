import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_category.dart';
import '../../domain/notice_feed.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// JSON shape of one notice as the API sends it (snake_case keys, see
/// build.yaml). Converted to the domain [Notice] with [toDomain].
@freezed
abstract class NoticeDto with _$NoticeDto {
  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  const NoticeDto._();

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toDomain() => Notice(
    id: id,
    category: NoticeCategory.fromName(category),
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: DateTime.parse(publishedAt).toLocal(),
    isRead: isRead,
    link: link == null ? null : Uri.tryParse(link!),
  );
}

/// `{ server_time, notices: [...] }`
@freezed
abstract class NoticeFeedDto with _$NoticeFeedDto {
  const factory NoticeFeedDto({
    required String serverTime,
    required List<NoticeDto> notices,
  }) = _NoticeFeedDto;

  const NoticeFeedDto._();

  factory NoticeFeedDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedDtoFromJson(json);

  NoticeFeed toDomain() => NoticeFeed(
    serverTime: DateTime.parse(serverTime).toLocal(),
    notices: notices.map((n) => n.toDomain()).toList(),
  );
}
