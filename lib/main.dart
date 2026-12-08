import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/debug/debug_switches.dart';
import 'features/notices/data/notice_data_module.dart';
import 'features/notices/domain/notice_repository.dart';

/// Composition root: the only file that connects the data layer to the rest
/// of the app (through a provider override).
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        // Riverpod 3 retries failed providers automatically. Here a failure
        // should show the error state and wait for the user's Retry.
        retry: (_, _) => null,
        overrides: [
          noticeRepositoryProvider.overrideWith(
            (ref) => createNoticeRepository(
              prefs: prefs,
              switches: ref.watch(debugSwitchesProvider),
            ),
          ),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
}
