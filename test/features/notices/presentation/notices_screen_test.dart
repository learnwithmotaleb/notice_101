import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_board_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/fake_notice_repository.dart';
import '../../../helpers/file_asset_loader.dart';

void main() {
  late FakeNoticeRepository repo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() {
    repo = FakeNoticeRepository([
      testNotice('a'),
      testNotice('b'),
      testNotice('c', read: true),
    ]);
  });

  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: const Locale('en'),
        saveLocale: false,
        assetLoader: const FileAssetLoader(),
        child: ProviderScope(
          retry: (_, _) => null,
          overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
          child: const NoticeApp(),
        ),
      ),
    );
    // Translations load from assets with real async IO, so give that real
    // time until the app's Scaffold is on screen.
    for (var i = 0; i < 40 && find.byType(Scaffold).evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }
    expect(find.byType(Scaffold), findsOneWidget);
    return ProviderScope.containerOf(tester.element(find.byType(NoticeApp)));
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('skeleton while loading, then the list with the unread badge', (
    tester,
  ) async {
    repo.loadGate = Completer<void>();
    await pumpApp(tester);
    expect(find.byKey(const Key('notice-skeleton')), findsOneWidget);

    repo.loadGate!.complete();
    await settle(tester);
    expect(find.byKey(const Key('notice-list')), findsOneWidget);
    expect(find.text('Title a'), findsOneWidget);
    expect(find.text('2'), findsOneWidget); // unread badge
  });

  testWidgets('tapping a notice opens it and counts the badge down', (
    tester,
  ) async {
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.text('Title a'));
    await settle(tester);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('a failed save shows a snackbar with Retry', (tester) async {
    repo.failSave = true;
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.text('Title a'));
    await settle(tester);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('2'), findsOneWidget); // rolled back
  });

  testWidgets('a failed reload shows the error state, even with old data', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await settle(tester);
    expect(find.byKey(const Key('notice-list')), findsOneWidget);

    repo.failLoad = true;
    repo.loadGate = Completer<void>();
    final reload = container
        .read(noticeBoardControllerProvider.notifier)
        .reload();
    await tester.pump();
    expect(find.byKey(const Key('notice-skeleton')), findsOneWidget);

    repo.loadGate!.complete();
    await reload;
    await settle(tester);
    expect(find.byKey(const Key('notice-error')), findsOneWidget);
    expect(find.text("You're offline"), findsOneWidget);

    repo.failLoad = false;
    repo.loadGate = null;
    await tester.tap(find.text('Retry'));
    await settle(tester);
    expect(find.byKey(const Key('notice-list')), findsOneWidget);
  });

  testWidgets('Unread filter shows "You\'re all caught up" when empty', (
    tester,
  ) async {
    repo.notices = [testNotice('c', read: true)];
    await pumpApp(tester);
    await settle(tester);

    await tester.tap(find.text('Unread'));
    await settle(tester);
    expect(find.text("You're all caught up"), findsOneWidget);
  });
}
