// Run with flutter test tool/visual_capture_test.dart --no-pub.
// Screenshots are review artifacts, not golden baselines.
// ignore_for_file: invalid_use_of_visible_for_testing_member
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cross_factor_fit/app.dart';
import 'package:cross_factor_fit/core/router/app_router.dart';
import 'package:cross_factor_fit/features/profile/presentation/widgets/rate_app_modal.dart';
import 'package:cross_factor_fit/features/profile/presentation/widgets/confirm_deletion_modal.dart';
import 'package:cross_factor_fit/features/recover/presentation/widgets/recovery_journal_sheet.dart';
import 'package:cross_factor_fit/features/recover/presentation/widgets/sleep_log_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_fonts/src/google_fonts_base.dart' as google_fonts_base;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Capture screens for Figma visual review', (tester) async {
    // Widget tests otherwise replace blurred shadows with solid outlines,
    // which misrepresents the Figma card shadows in visual-review captures.
    final previousDisableShadows = debugDisableShadows;
    debugDisableShadows = false;
    try {
      GoogleFonts.config.allowRuntimeFetching = false;
      // Geometry review can run without network. These aliases are confined to
      // generated test assets and never ship in the application. Use the original
      // fonts in assets/fonts for final typography approval.
      const fallback = bool.fromEnvironment('REVIEW_FALLBACK_FONTS');
      if (fallback) {
        var sdk = File(Platform.resolvedExecutable).parent;
        while (
            !Directory('${sdk.path}/artifacts/material_fonts').existsSync()) {
          if (sdk.parent.path == sdk.path) {
            throw StateError('Flutter font cache not found');
          }
          sdk = sdk.parent;
        }
        final aliases = <String>[];
        final variants = [
          'Thin',
          'ExtraLight',
          'Light',
          'Regular',
          'Medium',
          'SemiBold',
          'Bold',
          'ExtraBold',
          'Black'
        ];
        for (final family in ['Outfit', 'BarlowCondensed']) {
          for (var i = 0; i < variants.length; i++) {
            final alias = 'fonts/$family-${variants[i]}.ttf';
            final source = family == 'BarlowCondensed'
                ? 'robotocondensed-${i >= 5 ? 'bold' : 'regular'}.ttf'
                : 'roboto-${i >= 5 ? 'bold' : 'regular'}.ttf';
            final dest = File('build/unit_test_assets/$alias');
            dest.parent.createSync(recursive: true);
            File('${sdk.path}/artifacts/material_fonts/$source')
                .copySync(dest.path);
            aliases.add(alias);
          }
        }
        for (final variant in ['Italic', 'Regular']) {
          final alias = 'fonts/Lora-$variant.ttf';
          File('${sdk.path}/artifacts/material_fonts/roboto-italic.ttf')
              .copySync('build/unit_test_assets/$alias');
          aliases.add(alias);
        }
        google_fonts_base.assetManifest = _ReviewFontManifest(aliases);
      }
      final fonts = Directory('assets/fonts');
      if (fonts.existsSync()) {
        for (final file in fonts.listSync().whereType<File>()) {
          if (!file.path.endsWith('.ttf')) continue;
          final family = file.uri.pathSegments.last.split('-').first;
          final loader = FontLoader(family)
            ..addFont(
                Future.value(ByteData.sublistView(file.readAsBytesSync())));
          await loader.load();
        }
      }
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 812);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester.binding.setSurfaceSize(const Size(375, 812));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final key = GlobalKey();
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: RepaintBoundary(key: key, child: const CrossFactorFitApp()),
      ));
      final router = container.read(appRouterProvider);
      await tester.runAsync(() async {
        final iconFont = FontLoader('MaterialIcons')
          ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
        await iconFont.load();
        final context = tester.element(find.byType(MaterialApp));
        for (final file in Directory('assets/images')
            .listSync(recursive: true)
            .whereType<File>()) {
          if (!RegExp(r'\.(png|jpg|jpeg)$').hasMatch(file.path)) continue;
          await precacheImage(
              AssetImage(file.path.replaceAll('\\', '/')), context);
        }
      });
      final output =
          Directory(fallback ? 'build/geometry_review' : 'build/visual_review')
            ..createSync(recursive: true);
      Future<void> capture(String name) async {
        final frame = _references[name];
        if (frame != null && !name.endsWith('_modal')) {
          final png = File('build/figma_reference/$frame.png');
          if (png.existsSync()) {
            final header = ByteData.sublistView(png.readAsBytesSync());
            final frameSize = Size(
                375,
                (header.getUint32(20) * 375 / header.getUint32(16))
                    .roundToDouble());
            tester.view.physicalSize = frameSize;
            await tester.binding.setSurfaceSize(frameSize);
          }
        }
        await tester.pump();
        await tester.runAsync(() async {
          await GoogleFonts.pendingFonts();
        });
        if (name == 'breathing_active') {
          await tester.pump(const Duration(milliseconds: 1));
        } else {
          await tester.pumpAndSettle();
        }
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        await tester.runAsync(() async {
          final rendered = await boundary.toImage(pixelRatio: 1);
          final data =
              await rendered.toByteData(format: ui.ImageByteFormat.png);
          File('${output.path}/$name.png')
              .writeAsBytesSync(data!.buffer.asUint8List());
          rendered.dispose();
        });
      }

      const routes = <String, String>{
        'splash': '/splash',
        'signup': '/signup',
        'login': '/login',
        'verify': '/verify-email',
        'reset': '/reset-password',
        'home': '/home',
        'train': '/train',
        'fuel': '/fuel',
        'recover': '/recover',
        'profile': '/profile',
        'notifications': '/notifications',
        'subscription': '/subscription',
        'coach_setup': '/train/ai-setup',
        'train_locked': '/train/locked',
        'workout_detail': '/train/detail',
        'workout_setup': '/train/setup',
        'diet_update': '/fuel/update-diet',
        'recipe': '/fuel/recipe',
        'food_search': '/fuel/search',
        'scanner': '/fuel/scanner',
        'meditation': '/recover/meditation',
        'breathing': '/recover/breathing',
        'profile_overview': '/profile/edit',
        'profile_form': '/profile/edit-form',
        'macros': '/profile/macro-targets',
        'diet': '/profile/diet-preference',
        'religion': '/profile/religion-allergies',
        'dislikes': '/profile/dislikes',
        'medical': '/profile/medical-restrictions',
        'cuisines': '/profile/favorite-cuisines',
        'cooking': '/profile/cooking-skills',
        'goals': '/profile/goals',
        'weight': '/profile/log-weight',
        'language': '/profile/language',
        'password': '/profile/change-password',
      };
      for (final entry in routes.entries) {
        router.go(entry.value);
        await capture(entry.key);
      }
      for (var phase = 0; phase < 9; phase++) {
        router.go('/train/active-coach?phase=$phase');
        await capture('coach_$phase');
      }
      for (final flow in {
        'onboarding': 6,
        'questionnaire': 7,
        'recover/tutorial': 5
      }.entries) {
        router.go('/${flow.key}');
        for (var step = 0; step < flow.value; step++) {
          await capture('${flow.key.replaceAll('/', '_')}_$step');
          if (step < flow.value - 1) {
            await tester.tap(find.text('Continue').last);
            await tester.pumpAndSettle();
          }
        }
      }
      router.go('/train');
      await tester.pumpAndSettle();
      for (final entry
          in {'Log': 'train_log', 'Challenges': 'challenge'}.entries) {
        await tester.tap(find.text(entry.key).first);
        await capture(entry.value);
      }
      await tester.tap(find.text('Challenge of the day'));
      await capture('challenge_done');
      router.go('/notifications');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unread'));
      await capture('notification_unread');
      await tester.tap(find.text('Preferences'));
      await capture('notification_preferences');
      router.go('/fuel');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pro').first);
      await capture('fuel_locked');
      router.go('/recover');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pro').first);
      await capture('recover_locked');
      await tester.tap(find.text('Pro').first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Evening').first);
      await tester.tap(find.text('Evening').first);
      await capture('recover_evening');
      for (final entry
          in {'Mood': 'recover_mood', 'Mindful': 'recover_mindful'}.entries) {
        if (entry.key == 'Mindful') {
          await tester.ensureVisible(find.text('Morning').first);
          await tester.tap(find.text('Morning').first);
        }
        final target = find.text(entry.key).last;
        await tester.ensureVisible(target);
        await tester.tap(target);
        await capture(entry.value);
      }
      await tester.ensureVisible(find.text('Sleep').last);
      await tester.tap(find.text('Sleep').last);
      await tester.ensureVisible(find.text('Rain').first);
      await tester.tap(find.text('Rain').first);
      await capture('recover_mixer');
      router.go('/recover/meditation');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start'));
      await tester.pump(const Duration(seconds: 3));
      await capture('meditation_active');
      router.go(
          '/recover/meditation?category=Stress&title=Anxiety%20Release&minutes=7');
      await capture('stress');
      await tester.tap(find.text('Start'));
      await tester.pump(const Duration(seconds: 5));
      await capture('stress_active');
      router.go('/recover/breathing');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('breathing-circle')));
      await tester.pump(const Duration(seconds: 1));
      await capture('breathing_active');
      router.go('/fuel/update-diet');
      await tester.pumpAndSettle();
      final dropdowns = find.byType(DropdownButton<String>);
      for (var index = 0; index < 2; index++) {
        final dropdown = dropdowns.at(index);
        await tester.ensureVisible(dropdown);
        await tester.tap(dropdown);
        await capture('diet_dropdown_$index');
        router.pop();
        await tester.pumpAndSettle();
      }
      router.go('/splash');
      await tester.pumpAndSettle();
      await tester.tap(find.text('EN'));
      await capture('language_sheet');
      router.pop();
      await tester.pumpAndSettle();
      router.go('/recover');
      await tester.pumpAndSettle();
      final addNote = find.text('Add note');
      await tester.ensureVisible(addNote);
      await tester.tap(addNote);
      await capture('reflection_sheet');
      Navigator.of(tester.element(find.byType(RecoveryJournalSheet))).pop();
      await tester.pumpAndSettle();
      router.go('/profile');
      await tester.pumpAndSettle();
      await tester.binding.setSurfaceSize(const Size(375, 812));
      tester.view.physicalSize = const Size(375, 812);
      final modalContext = tester.element(find.byType(Scaffold).last);
      final rating = RateAppModal.show(modalContext);
      await capture('rate_modal');
      Navigator.of(modalContext, rootNavigator: true).pop();
      await rating;
      await tester.pumpAndSettle();
      final deletion = ConfirmDeletionModal.show(modalContext);
      await capture('delete_modal');
      Navigator.of(modalContext, rootNavigator: true).pop();
      await deletion;
      await tester.pumpAndSettle();
      final sleep = SleepLogModal.show(modalContext);
      await capture('sleep_modal');
      Navigator.of(modalContext, rootNavigator: true).pop();
      await sleep;
      await tester.pumpWidget(const SizedBox.shrink());
    } finally {
      debugDisableShadows = previousDisableShadows;
    }
  });
}

const _references = {
  'rate_modal': '2221_21978',
  'delete_modal': '2221_22000',
  'sleep_modal': '2219_18814',
  'train_log': '2219_19803',
  'challenge': '2219_19911',
  'challenge_done': '2281_2071',
  'notification_preferences': '2219_21447',
  'fuel_locked': '2219_15416',
  'recover_locked': '2219_15028',
  'recover_evening': '2219_17275',
  'recover_mood': '2219_17275',
  'recover_mindful': '2219_17704',
  'recover_mixer': '2219_18114',
  'meditation_active': '2219_18728',
  'stress': '2219_18755',
  'stress_active': '2219_18787',
  'breathing_active': '2219_18909',
  'splash': '2219_10291',
  'signup': '2219_13183',
  'login': '2219_13219',
  'verify': '2219_13257',
  'reset': '2219_13289',
  'home': '2219_14515',
  'train': '2219_19647',
  'fuel': '2219_15794',
  'recover': '2219_16865',
  'profile': '2221_22019',
  'notifications': '2219_21547',
  'subscription': '2221_23099',
  'coach_setup': '2219_19559',
  'train_locked': '2219_15277',
  'workout_detail': '2219_20011',
  'workout_setup': '2219_20082',
  'diet_update': '2219_16285',
  'recipe': '2219_16369',
  'food_search': '2219_16455',
  'scanner': '2219_16675',
  'meditation': '2219_18696',
  'breathing': '2219_18870',
  'profile_overview': '2221_22271',
  'profile_form': '2221_22363',
  'macros': '2221_22422',
  'diet': '2221_22482',
  'religion': '2221_22535',
  'dislikes': '2221_22659',
  'medical': '2221_22728',
  'cuisines': '2221_22776',
  'cooking': '2221_22829',
  'goals': '2221_22872',
  'weight': '2221_22967',
  'language': '2221_23020',
  'password': '2221_23227',
  'coach_0': '2219_20287',
  'coach_1': '2273_1943',
  'coach_2': '2219_21314',
  'coach_3': '2219_20379',
  'coach_4': '2219_20765',
  'coach_5': '2219_20575',
  'coach_6': '2219_20469',
  'coach_7': '2219_20668',
  'coach_8': '2219_20193',
  'onboarding_0': '2219_13953',
  'onboarding_1': '2219_13596',
  'onboarding_2': '2219_13635',
  'onboarding_3': '2219_13705',
  'onboarding_4': '2219_13759',
  'onboarding_5': '2219_13825',
  'questionnaire_0': '2219_13318',
  'questionnaire_1': '2219_13365',
  'questionnaire_2': '2219_13419',
  'questionnaire_3': '2273_1744',
  'questionnaire_4': '2219_13468',
  'questionnaire_5': '2219_13523',
  'questionnaire_6': '2219_13561',
  'recover_tutorial_0': '2219_18543',
  'recover_tutorial_1': '2219_18572',
  'recover_tutorial_2': '2219_18603',
  'recover_tutorial_3': '2219_18634',
  'recover_tutorial_4': '2219_18665',
};

class _ReviewFontManifest implements AssetManifest {
  _ReviewFontManifest(this.assets);
  final List<String> assets;
  @override
  List<String> listAssets() => assets;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
