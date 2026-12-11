import 'package:cross_factor_fit/app.dart';
import 'package:cross_factor_fit/core/router/app_router.dart';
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

  for (final size in [const Size(320, 568), const Size(390, 844)]) {
    testWidgets(
        'All planned screens fit a ${size.width} x ${size.height} phone',
        (tester) async {
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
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
        problems.add(
            '$currentRoute: ${details.exceptionAsString().split('\n').first} $location');
      };
      for (final route in routes) {
        currentRoute = route;
        router.go(route);
        await tester.pumpAndSettle();
        expect(find.textContaining('no routes for location'), findsNothing,
            reason: route);
      }
      FlutterError.onError = previousHandler;
      for (final problem in problems) {
        debugPrint('UI_ISSUE: $problem');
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
