import 'package:cross_factor_fit/app.dart';
import 'package:cross_factor_fit/core/router/app_router.dart';
import 'package:cross_factor_fit/features/profile/presentation/widgets/confirm_deletion_modal.dart';
import 'package:cross_factor_fit/features/profile/presentation/widgets/rate_app_modal.dart';
import 'package:cross_factor_fit/features/recover/presentation/widgets/recovery_journal_sheet.dart';
import 'package:cross_factor_fit/features/recover/presentation/widgets/sleep_log_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);
  final routes = [
    '/splash',
    '/onboarding',
    '/login',
    '/signup',
    '/reset-password',
    '/verify-email',
    '/questionnaire',
    '/home',
    '/fuel',
    '/train',
    '/recover',
    '/profile',
    '/notifications',
    '/subscription',
    '/train/ai-setup',
    '/train/locked',
    '/train/detail',
    '/train/setup',
    for (int phase = 0; phase < 9; phase++) '/train/active-coach?phase=$phase',
    '/fuel/update-diet',
    '/fuel/recipe',
    '/fuel/search',
    '/fuel/scanner',
    '/recover/tutorial',
    '/recover/meditation',
    '/recover/breathing',
    '/profile/edit',
    '/profile/edit-form',
    '/profile/macro-targets',
    '/profile/diet-preference',
    '/profile/religion-allergies',
    '/profile/dislikes',
    '/profile/medical-restrictions',
    '/profile/favorite-cuisines',
    '/profile/cooking-skills',
    '/profile/goals',
    '/profile/log-weight',
    '/profile/language',
    '/profile/change-password',
  ];

  for (final (size, textScale) in [
    (const Size(320, 568), 1.0),
    (const Size(360, 640), 1.0),
    (const Size(390, 844), 1.0),
    (const Size(414, 736), 1.0),
    (const Size(480, 960), 1.0),
    (const Size(568, 320), 1.0),
    (const Size(844, 390), 1.0),
    (const Size(768, 1024), 1.0),
    (const Size(1024, 768), 1.0),
    (const Size(320, 568), 1.5),
  ]) {
    testWidgets(
        'Routes and alternate states at ${size.width} x ${size.height}, text scale $textScale',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.view.padding = size.width > size.height
          ? const FakeViewPadding(left: 32, right: 12, bottom: 16)
          : const FakeViewPadding(top: 32, bottom: 24);
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final container = ProviderContainer();
      final router = container.read(appRouterProvider);
      addTearDown(container.dispose);
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: const CrossFactorFitApp(),
      ));
      final problems = <String>[];
      var currentRoute = '';
      final previousHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        final location = RegExp(r'lib/[^\s:]+\.dart:\d+')
                .firstMatch(details.toString())
                ?.group(0) ??
            '';
        final issue =
            '$currentRoute: ${details.exceptionAsString().split('\n').first} $location';
        problems.add(issue);
        debugPrint('UI_ISSUE: $issue');
      };
      Future<void> tapText(String text, {bool last = false}) async {
        final matches = find.text(text);
        expect(matches, findsWidgets, reason: currentRoute);
        final target = last ? matches.last : matches.first;
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        expect(target.hitTestable(), findsOneWidget, reason: currentRoute);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      Future<void> visit(String route) async {
        currentRoute = route;
        router.go(route);
        await tester.pumpAndSettle();
        expect(find.textContaining('no routes for location'), findsNothing,
            reason: route);
      }

      try {
        for (final route in routes) {
          await visit(route);
        }
        for (final (route, stepCount) in [
          ('/onboarding', 6),
          ('/questionnaire', 7),
          ('/recover/tutorial', 5),
        ]) {
          await visit(route);
          for (var step = 1; step < stepCount; step++) {
            currentRoute = '$route step ${step + 1}';
            await tapText('Continue', last: true);
          }
        }
        for (final (route, actions) in [
          ('/train', ['Log', 'Challenges', 'Challenge of the day']),
          ('/fuel', ['Pro', 'Pro']),
          ('/recover', ['Pro', 'Pro', 'Evening', 'Mood', 'Mindful', 'Rain']),
          ('/notifications', ['Unread', 'Preferences']),
        ]) {
          await visit(route);
          for (final action in actions) {
            currentRoute = '$route → $action';
            await tapText(action,
                last: action == 'Mood' || action == 'Mindful');
          }
        }
        await visit('/fuel/update-diet');
        for (var index = 0; index < 2; index++) {
          currentRoute = 'Update diet plan dropdown ${index + 1}';
          final dropdown = find.byType(DropdownButton<String>).at(index);
          await tester.ensureVisible(dropdown);
          await tester.tap(dropdown);
          await tester.pumpAndSettle();
          router.pop();
          await tester.pumpAndSettle();
        }
        await visit('/splash');
        currentRoute = 'Language selector sheet';
        await tapText('EN');
        final languageContext = tester.element(find.text('Select Language'));
        Navigator.of(languageContext).pop();
        await tester.pumpAndSettle();

        await visit('/profile');
        final context = tester.element(find.byType(Scaffold).last);
        for (final (label, action, showSheet)
            in <(String, String, Future<Object?> Function())>[
          ('Rating sheet', 'Submit', () => RateAppModal.show(context)),
          (
            'Deletion sheet',
            'No, keep account',
            () => ConfirmDeletionModal.show(context)
          ),
          ('Sleep log sheet', 'Save sleep', () => SleepLogModal.show(context)),
          (
            'Reflection sheet',
            'Save reflection',
            () => RecoveryJournalSheet.show(context, const RecoveryReflection())
          ),
        ]) {
          currentRoute = label;
          final result = showSheet();
          await tester.pumpAndSettle();
          final button = find.text(action);
          await tester.ensureVisible(button);
          expect(button.hitTestable(), findsOneWidget, reason: label);
          Navigator.of(context, rootNavigator: true).pop();
          await tester.pumpAndSettle();
          await result;
        }
      } finally {
        FlutterError.onError = previousHandler;
      }
      expect(problems, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('Train links open setup and requested coach phase',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final router = container.read(appRouterProvider);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const CrossFactorFitApp(),
    ));
    router.go('/train/ai-coach-setup');
    await tester.pumpAndSettle();
    expect(
        router.routerDelegate.currentConfiguration.uri.path, '/train/ai-setup');
    router.go('/train/active-coach?phase=8');
    await tester.pumpAndSettle();
    expect(find.text('Gym'), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
