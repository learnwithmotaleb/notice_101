import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/notice.dart';
import '../../domain/notice_category.dart';
import '../utils/notice_formatters.dart';

/// One notice. Tapping it opens it in place to show the full text.
///
/// Unread does not rely on colour alone. An unread card has:
/// * a bold title,
/// * a "New" text label,
/// * a filled dot (a shape, not just a hue),
/// * a thicker outline.
/// Read cards use normal weight and fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.serverTime,
    required this.expanded,
    required this.onTap,
    this.onOpenLink,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool expanded;
  final VoidCallback onTap;
  final ValueChanged<Uri>? onOpenLink;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;
    final radius = BorderRadius.circular(spacing.radius);

    return Semantics(
      button: true,
      expanded: expanded,
      label: unread ? 'notices.unreadNotice'.tr() : 'notices.readNotice'.tr(),
      hint: expanded
          ? 'notices.tapToCollapse'.tr()
          : 'notices.tapToExpand'.tr(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: unread ? scheme.surface : scheme.surfaceContainerLow,
          borderRadius: radius,
          border: Border.all(
            color: unread ? scheme.primary : scheme.outlineVariant,
            width: unread ? 1.5 : 1,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: unread ? 1 : 0.62,
              child: Padding(
                padding: EdgeInsets.all(spacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _MetaRow(
                      notice: notice,
                      serverTime: serverTime,
                      expanded: expanded,
                    ),
                    SizedBox(height: spacing.sm),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (unread) ...[
                          Padding(
                            padding: EdgeInsets.only(top: spacing.sm - 1),
                            child: Icon(
                              Icons.circle,
                              size: 9,
                              color: scheme.primary,
                            ),
                          ),
                          SizedBox(width: spacing.sm),
                        ],
                        Expanded(
                          child: Text(
                            notice.title(lang),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: unread
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                        if (unread) ...[
                          SizedBox(width: spacing.sm),
                          _NewLabel(),
                        ],
                      ],
                    ),
                    SizedBox(height: spacing.xs),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notice.body(lang),
                            maxLines: expanded ? null : 1,
                            overflow: expanded ? null : TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                              height: 1.45,
                            ),
                          ),
                          if (expanded && notice.link != null) ...[
                            SizedBox(height: spacing.md),
                            ActionChip(
                              avatar: Icon(
                                Icons.attach_file,
                                size: 18,
                                color: scheme.primary,
                              ),
                              label: Text('notices.attachment'.tr()),
                              onPressed: () => onOpenLink?.call(notice.link!),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.notice,
    required this.serverTime,
    required this.expanded,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool expanded;

  static const _icons = {
    NoticeCategory.exams: Icons.edit_note_rounded,
    NoticeCategory.classes: Icons.class_outlined,
    NoticeCategory.general: Icons.campaign_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;
    final small = theme.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return Row(
      children: [
        Icon(_icons[notice.category], size: 16, color: scheme.primary),
        SizedBox(width: spacing.xs),
        Text('category.${notice.category.name}'.tr(), style: small),
        if (notice.link != null) ...[
          SizedBox(width: spacing.sm),
          Icon(Icons.attach_file, size: 14, color: scheme.onSurfaceVariant),
        ],
        const Spacer(),
        Text(
          formatPublished(
            context,
            publishedAt: notice.publishedAt,
            serverTime: serverTime,
          ),
          style: small,
        ),
        SizedBox(width: spacing.xs),
        AnimatedRotation(
          turns: expanded ? 0.5 : 0,
          duration: const Duration(milliseconds: 200),
          child: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _NewLabel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(spacing.radius),
      ),
      child: Text(
        'notices.new'.tr(),
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: scheme.primary, fontWeight: FontWeight.w700),
      ),
    );
  }
}
