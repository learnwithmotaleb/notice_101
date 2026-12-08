import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

/// Loading placeholders shaped like notice cards, gently pulsing.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.count = 6});

  final int count;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.45,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return FadeTransition(
      opacity: _pulse,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(spacing.lg),
        itemCount: widget.count,
        separatorBuilder: (_, _) => SizedBox(height: spacing.md),
        itemBuilder: (_, i) => _SkeletonCard(wideTitle: i.isEven),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.wideTitle});

  final bool wideTitle;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.all(spacing.lg),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(spacing.radius),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              _Bone(width: 70, height: 12),
              Spacer(),
              _Bone(width: 90, height: 12),
            ],
          ),
          SizedBox(height: spacing.md),
          FractionallySizedBox(
            widthFactor: wideTitle ? 0.75 : 0.55,
            child: const _Bone(height: 16),
          ),
          SizedBox(height: spacing.sm),
          const _Bone(height: 12),
        ],
      ),
    );
  }
}

class _Bone extends StatelessWidget {
  const _Bone({this.width, required this.height});

  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(context.spacing.xs),
      ),
    );
  }
}
