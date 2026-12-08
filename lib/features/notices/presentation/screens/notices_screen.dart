import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../domain/notice_exception.dart';
import '../controllers/notice_board_controller.dart';
import '../controllers/notice_board_state.dart';
import '../utils/notice_formatters.dart';
import '../widgets/debug_sheet.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/notices_message_view.dart';

/// The only screen. It covers:
/// 1. Notices list (loading, empty and error states included),
/// 2. a notice opened in place,
/// 3. a failed save rolled back, with a snackbar offering Retry.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(noticeBoardControllerProvider);
    final controller = ref.read(noticeBoardControllerProvider.notifier);

    // One-off failures arrive as events and are shown as snackbars.
    ref.listen(noticeBoardControllerProvider.select((s) => s.value?.event), (
      previous,
      event,
    ) {
      if (event == null || event == previous) return;
      _showFailureSnackBar(context, event, () => controller.retry(event));
    });

    // Order matters. In Riverpod 3, AsyncLoading and AsyncError keep the
    // previous data, so loading and error are checked before the data.
    // Pull to refresh never enters AsyncLoading (the controller keeps the
    // list on screen), so only the first load and a full reload show the
    // skeleton.
    final Widget body;
    if (board.isLoading) {
      body = const NoticeSkeletonList(key: Key('notice-skeleton'));
    } else if (board.hasError) {
      final offline = switch (board.error) {
        NoticeLoadException(:final offline) => offline,
        _ => false,
      };
      body = NoticesMessageView(
        key: const Key('notice-error'),
        isError: true,
        icon: offline ? Icons.wifi_off_rounded : Icons.cloud_off_rounded,
        title: offline ? 'error.offlineTitle'.tr() : 'error.genericTitle'.tr(),
        message: offline
            ? 'error.offlineMessage'.tr()
            : 'error.genericMessage'.tr(),
        actionLabel: 'error.retry'.tr(),
        onAction: controller.reload,
      );
    } else {
      body = _NoticeBoard(
        key: const Key('notice-board'),
        state: board.requireValue,
        controller: controller,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('notices.title'.tr()),
        actions: [
          _LanguageButton(),
          _ThemeButton(),
          if (kDebugMode)
            IconButton(
              key: const Key('debug-button'),
              tooltip: 'debug.open'.tr(),
              icon: const Icon(Icons.bug_report_outlined),
              onPressed: () => DebugSheet.show(context),
            ),
          SizedBox(width: context.spacing.xs),
        ],
      ),
      // Each body has its own key, so the switcher can cross-fade between
      // skeleton, list and error without mixing them up.
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: body,
      ),
    );
  }

  void _showFailureSnackBar(
    BuildContext context,
    NoticeBoardEvent event,
    VoidCallback onRetry,
  ) {
    final message = switch (event.kind) {
      NoticeBoardEventKind.markReadFailed => 'snackbar.markReadFailed',
      NoticeBoardEventKind.markAllFailed => 'snackbar.markAllFailed',
      NoticeBoardEventKind.refreshFailed => 'snackbar.refreshFailed',
    };
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message.tr()),
          duration: const Duration(seconds: 6),
          action: SnackBarAction(
            label: 'snackbar.retry'.tr(),
            onPressed: onRetry,
          ),
        ),
      );
  }
}

class _NoticeBoard extends StatelessWidget {
  const _NoticeBoard({
    super.key,
    required this.state,
    required this.controller,
  });

  final NoticeBoardState state;
  final NoticeBoardController controller;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final visible = state.visibleNotices;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(spacing.lg, 0, spacing.sm, spacing.xs),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  state.unreadCount > 0
                      ? 'notices.unreadSummary'.tr(
                          args: [formatCount(context, state.unreadCount)],
                        )
                      : 'notices.allReadSummary'.tr(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              TextButton.icon(
                key: const Key('mark-all-read'),
                onPressed: state.canMarkAllRead ? controller.markAllRead : null,
                icon: const Icon(Icons.done_all_rounded, size: 18),
                label: Text('notices.markAllRead'.tr()),
              ),
            ],
          ),
        ),
        NoticeFilterBar(
          readFilter: state.readFilter,
          category: state.category,
          unreadCount: state.unreadCount,
          onReadFilter: controller.setReadFilter,
          onCategory: controller.toggleCategory,
        ),
        SizedBox(height: spacing.sm),
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: visible.isEmpty
                ? _emptyView()
                : ListView.separated(
                    key: const Key('notice-list'),
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      spacing.lg,
                      spacing.xs,
                      spacing.lg,
                      spacing.xxl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => SizedBox(height: spacing.md),
                    itemBuilder: (context, i) {
                      final notice = visible[i];
                      return NoticeCard(
                        key: ValueKey(notice.id),
                        notice: notice,
                        serverTime: state.serverTime,
                        expanded: state.expandedIds.contains(notice.id),
                        onTap: () => controller.toggle(notice.id),
                        onOpenLink: (uri) => launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  Widget _emptyView() {
    if (state.notices.isEmpty) {
      return NoticesMessageView(
        key: const Key('notice-empty'),
        icon: Icons.inbox_outlined,
        title: 'empty.noneTitle'.tr(),
        message: 'empty.noneMessage'.tr(),
        actionLabel: 'empty.refresh'.tr(),
        onAction: controller.refresh,
      );
    }
    if (state.readFilter == ReadFilter.unread) {
      return NoticesMessageView(
        key: const Key('notice-caught-up'),
        icon: Icons.task_alt_rounded,
        title: 'empty.caughtUpTitle'.tr(),
        message: 'empty.caughtUpMessage'.tr(),
      );
    }
    return NoticesMessageView(
      key: const Key('notice-category-empty'),
      icon: Icons.filter_alt_off_outlined,
      title: 'empty.categoryTitle'.tr(),
      message: 'empty.categoryMessage'.tr(),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale.languageCode == 'bn';
    return Tooltip(
      message: 'settings.switchLanguage'.tr(),
      child: TextButton(
        key: const Key('language-button'),
        onPressed: () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
        child: Text('settings.languageShort'.tr()),
      ),
    );
  }
}

class _ThemeButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    return IconButton(
      key: const Key('theme-button'),
      tooltip: isDark ? 'settings.lightMode'.tr() : 'settings.darkMode'.tr(),
      icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      onPressed: () =>
          ref.read(themeModeControllerProvider.notifier).toggle(brightness),
    );
  }
}
