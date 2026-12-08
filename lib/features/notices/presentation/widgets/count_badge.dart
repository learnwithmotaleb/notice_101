import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../utils/notice_formatters.dart';

/// Small pill with the unread count. It animates when the number changes,
/// so the count-down after opening a notice is easy to notice.
class CountBadge extends StatelessWidget {
  const CountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) =>
          ScaleTransition(scale: animation, child: child),
      child: Container(
        key: ValueKey(count),
        constraints: const BoxConstraints(minWidth: 20),
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.xs + 2,
          vertical: 1,
        ),
        decoration: BoxDecoration(
          color: count > 0 ? scheme.error : scheme.outline,
          borderRadius: BorderRadius.circular(context.spacing.radius),
        ),
        child: Text(
          formatCount(context, count),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: scheme.onError, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
