import 'package:cross_factor_fit/app.dart';
import 'package:cross_factor_fit/core/router/app_router.dart';
import 'package:cross_factor_fit/features/profile/presentation/controllers/profile_details.dart';
import 'package:cross_factor_fit/features/recover/presentation/screens/breathing_session_screen.dart';
import 'package:cross_factor_fit/features/recover/presentation/screens/meditation_session_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

Future<ProviderContainer> openScreen(WidgetTester tester, String route) async {
  await tester.binding.setSurfaceSize(const Size(320, 568));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final container = ProviderContainer();
  addTearDown(container.dispose);
  await tester.pumpWidget(UncontrolledProviderScope(
    container: container,
    child: const CrossFactorFitApp(),
  ));
  container.read(appRouterProvider).go(route);
  await tester.pumpAndSettle();
  return container;
}

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('Onboarding follows the six slides in the implementation plan',
      (tester) async {
    await openScreen(tester, '/onboarding');
    final slides = [
      'Smart personalized meal plan',
      'A week of meals, built around you',
      'Master your macros for\nnutritional balance',
      'Scan every meal',
      'Scanned in 1.2s',
      'All in one place',
    ];
    for (int i = 0; i < slides.length; i++) {
      expect(find.textContaining(slides[i]), findsWidgets,
          reason: 'Slide ${i + 1}');
      if (i < slides.length - 1) {
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
      }
    }
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Macro presets retain the selected Figma split', (tester) async {
    final container = await openScreen(tester, '/profile/macro-targets');
    await tester.tap(find.text('30%, 30%, 40%'));
    await tester.pumpAndSettle();
    expect(container.read(macroTargetsProvider), [30, 30, 40]);
    container.read(appRouterProvider).go('/profile');
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/profile/macro-targets');
    await tester.pumpAndSettle();
    expect(container.read(macroTargetsProvider).reduce((a, b) => a + b), 100);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Profile form validates and updates the profile overview',
      (tester) async {
    final container = await openScreen(tester, '/profile/edit-form');
    await tester.enterText(
        find.byKey(const ValueKey('Full name')), 'Alex Smith');
    final email = find.byKey(const ValueKey('Email'));
    await tester.enterText(email, 'invalid');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(container.read(profileDetailsProvider).name, 'Ayaan Rahman');
    await tester.ensureVisible(email);
    await tester.enterText(email, 'alex@example.com');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(container.read(profileDetailsProvider).name, 'Alex Smith');
    expect(find.text('Alex Smith'), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Meditation can pause, resume and reset on a short phone',
      (tester) async {
    await openScreen(tester, '/recover/meditation');
    await tester.ensureVisible(find.text('Start'));
    await tester.tap(find.text('Start'));
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('2:57'), findsOneWidget);
    await tester.tap(find.text('Pause'));
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('2:57'), findsOneWidget);
    await tester.ensureVisible(find.text('Resume'));
    await tester.tap(find.text('Resume'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('2:56'), findsOneWidget);
    await tester.tap(find.byTooltip('Reset session'));
    await tester.pump();
    expect(find.text('3:00'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Breathing advances phases and pauses without losing time',
      (tester) async {
    await openScreen(tester, '/recover/breathing');
    await tester.ensureVisible(find.byKey(const ValueKey('breathing-circle')));
    await tester.tap(find.byKey(const ValueKey('breathing-circle')));
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Hold'), findsOneWidget);
    expect(find.text('0:04'), findsOneWidget);
    await tester.tap(find.text('Pause'));
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('0:04'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Recovery reflection saves and can be reopened', (tester) async {
    await openScreen(tester, '/recover');
    final addNote = find.text('Add note');
    await tester.ensureVisible(addNote);
    await tester.tap(addNote);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Feeling rested');
    await tester.ensureVisible(find.text('Save reflection'));
    await tester.tap(find.text('Save reflection'));
    await tester.pumpAndSettle();
    await tester.tap(addNote);
    await tester.pumpAndSettle();
    expect(find.text('Feeling rested'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Home verse share action fits a small phone', (tester) async {
    await openScreen(tester, '/home');
    final share = find.widgetWithText(ElevatedButton, 'Share');
    await tester.ensureVisible(share);
    await tester.pumpAndSettle();
    final reference = find.text('Proverbs 31:25');
    expect(tester.getCenter(share).dx,
        greaterThan(tester.getTopRight(reference).dx));
    await tester.tap(share);
    await tester.pump();
    expect(find.text('Proverbs 31:25 copied to share!'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Alternate Train tabs fit a small phone', (tester) async {
    await openScreen(tester, '/train');
    for (final tab in ['Log', 'Challenges', 'Workouts']) {
      final label = find.text(tab).first;
      await tester.ensureVisible(label);
      await tester.tap(label);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: tab);
      if (tab == 'Challenges') {
        final challenge = find.text('Challenge of the day');
        await tester.ensureVisible(challenge);
        await tester.tap(challenge);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'Completed challenge');
      }
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('All seven assessment pages fit a small phone', (tester) async {
    final container = await openScreen(tester, '/questionnaire');
    for (int page = 0; page < 7; page++) {
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull,
          reason: 'Assessment page ${page + 1}');
    }
    expect(
        container
            .read(appRouterProvider)
            .routerDelegate
            .currentConfiguration
            .uri
            .path,
        '/home');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Notification filters and preferences fit a small phone',
      (tester) async {
    await openScreen(tester, '/notifications');
    for (final filter in ['Unread', 'All']) {
      await tester.tap(find.text(filter).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: filter);
    }
    await tester.tap(find.text('Preferences'));
    await tester.pumpAndSettle();
    expect(find.text('General'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Fuel and Recover alternate states fit a small phone',
      (tester) async {
    final container = await openScreen(tester, '/fuel');
    await tester.tap(find.text('Pro').first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Fuel locked');
    container.read(appRouterProvider).go('/recover');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Evening').first);
    await tester.tap(find.text('Evening').first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Evening ritual');
    await tester.ensureVisible(find.text('Rain').first);
    await tester.tap(find.text('Rain').first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Active soundscape');
    await tester.ensureVisible(find.text('Pro').first);
    await tester.tap(find.text('Pro').first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Recover locked');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final screen in [
    const BreathingSessionScreen(),
    const MeditationSessionScreen()
  ]) {
    testWidgets('${screen.runtimeType} supports large text', (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(MaterialApp(
          theme: ThemeData.dark(),
          home: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
              child: screen)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
