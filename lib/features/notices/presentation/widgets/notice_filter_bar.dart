import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/notice_category.dart';
import '../controllers/notice_board_state.dart';
import 'count_badge.dart';

/// All / Unread chips (with the unread count badge), then category chips.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.readFilter,
    required this.category,
    required this.unreadCount,
    required this.onReadFilter,
    required this.onCategory,
  });

  final ReadFilter readFilter;
  final NoticeCategory? category;
  final int unreadCount;
  final ValueChanged<ReadFilter> onReadFilter;
  final ValueChanged<NoticeCategory> onCategory;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Semantics(
      container: true,
      label: 'filters.label'.tr(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: spacing.lg),
        child: Row(
          children: [
            ChoiceChip(
              label: Text('filters.all'.tr()),
              selected: readFilter == ReadFilter.all,
              onSelected: (_) => onReadFilter(ReadFilter.all),
            ),
            SizedBox(width: spacing.sm),
            ChoiceChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('filters.unread'.tr()),
                  SizedBox(width: spacing.xs + 2),
                  CountBadge(count: unreadCount),
                ],
              ),
              selected: readFilter == ReadFilter.unread,
              onSelected: (_) => onReadFilter(ReadFilter.unread),
            ),
            Container(
              height: 24,
              width: 1,
              margin: EdgeInsets.symmetric(horizontal: spacing.md),
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            for (final c in NoticeCategory.values) ...[
              FilterChip(
                label: Text('filters.${c.name}'.tr()),
                selected: category == c,
                onSelected: (_) => onCategory(c),
              ),
              SizedBox(width: spacing.sm),
            ],
          ],
        ),
      ),
    );
  }
}
