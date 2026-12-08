import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_switches.dart';
import '../../../../core/theme/app_spacing.dart';
import '../controllers/notice_board_controller.dart';

/// Debug-only bottom sheet with the "fail next call once" switches.
/// The screen shows its button only in debug builds.
class DebugSheet extends ConsumerWidget {
  const DebugSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (_) => const DebugSheet(),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final switches = ref.watch(debugSwitchesProvider);
    final spacing = context.spacing;
    return SafeArea(
      child: ListenableBuilder(
        listenable: switches,
        builder: (context, _) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.xl),
              child: Text(
                'debug.title'.tr(),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                spacing.xl,
                spacing.xs,
                spacing.xl,
                spacing.sm,
              ),
              child: Text('debug.subtitle'.tr()),
            ),
            SwitchListTile(
              key: const Key('debug-fail-load'),
              title: Text('debug.failNextLoad'.tr()),
              subtitle: Text('debug.failNextLoadHint'.tr()),
              value: switches.failNextLoad,
              onChanged: (v) => switches.failNextLoad = v,
            ),
            SwitchListTile(
              key: const Key('debug-fail-save'),
              title: Text('debug.failNextSave'.tr()),
              subtitle: Text('debug.failNextSaveHint'.tr()),
              value: switches.failNextSave,
              onChanged: (v) => switches.failNextSave = v,
            ),
            Padding(
              padding: EdgeInsets.all(spacing.lg),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.restart_alt),
                  label: Text('debug.reload'.tr()),
                  onPressed: () {
                    Navigator.of(context).pop();
                    ref.read(noticeBoardControllerProvider.notifier).reload();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
