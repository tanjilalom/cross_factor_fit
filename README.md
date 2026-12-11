# Cross Factor Fit

Cross Factor Fit is a faith-centered fitness and wellness app built with Flutter. It brings workouts, nutrition, recovery, and daily Scripture into one place. The mobile interface uses high contrast and legible type to make the app easier to use, including for middle-aged and older adults.

This checkout is an interactive UI preview based on the Cross Factor Fit V1.1 design. It runs with sample data and in-memory state. You can explore the flows locally without a backend, an API key, or a real account.

## Explore the app

The welcome screen offers two paths. **Let's move** opens the six-slide introduction, then signup, email verification, and a seven-step assessment covering personal details, measurements, activity, equipment, goals, eating habits, and a health acknowledgment. Use a sample address such as `demo@example.com`, a sample password of at least eight characters, and any six digits for the verification preview. **Already a user** opens the login form. Enter the same sample email and password to go straight to Home.

| Tab | What you can explore |
| --- | --- |
| **Home** | Daily wellness summary, hydration controls, weight check-in, challenges, and a King James Version Scripture card. |
| **Fuel** | Sample meal plans and nutrition targets, recipe details, diet settings, food search, and the scanner preview. |
| **Train** | Workout browsing, categories and difficulty filters, workout setup, and a coach preview with exercise phases and timers. |
| **Recover** | Readiness and sleep screens, a reflection journal, timed breathing and meditation, and soundscape controls. |
| **Profile** | Profile editing, goals, weight entry, nutrition targets, dietary preferences, and account settings. |

The app also includes a sample notification inbox with preferences and a Premium screen with monthly and yearly plan options.

## Current implementation

- **Accounts and payments.** Signup, login, verification, and password reset exercise local form and navigation behavior. Account services, email delivery, purchase processing, and subscription access checks are pending.
- **Fitness and food data.** The dashboard, workouts, recipes, and notifications use sample content. The scanner, voice coach, and sound mixer show their intended interfaces. Camera-based food recognition, an AI service, and bundled coach or soundscape recordings are absent from this checkout.
- **Storage.** Interactive changes such as hydration, profile edits, and recovery reflections live in memory and reset when the app restarts. Drift table definitions are present for verses, workout and food logs, readiness, and journal entries. Database integration is pending.

## Run locally

Use a Flutter SDK compatible with [`pubspec.lock`](pubspec.lock), which requires Flutter **3.44.0 or later** and Dart **3.13.0 or later within Dart 3**. Use the Dart SDK bundled with Flutter. For the mobile preview, have an Android emulator or connected Android device ready, or use an iOS simulator on macOS.

Run these commands from the repository root.

```sh
flutter doctor
flutter pub get
flutter devices
flutter run -d <device-id>
```

Replace `<device-id>` with an ID shown by `flutter devices`. If your target is missing, start the emulator or simulator or connect the device, then check `flutter doctor` for any missing platform tools.

To build an Android APK with the Android toolchain installed, run `flutter build apk`. The APK is written to `build/app/outputs/flutter-apk/app-release.apk`. The current release configuration uses debug signing for local builds.

## How the code is organized

Flutter renders the app, Riverpod provides shared state, and GoRouter manages navigation. The five main tabs use a stateful navigation shell to retain each tab's state while you switch between them. Individual screens manage temporary values such as form inputs and timer controls.

| Path | What lives there |
| --- | --- |
| [`lib/main.dart`](lib/main.dart) and [`lib/app.dart`](lib/app.dart) | App startup, Riverpod scope, dark theme, and router configuration. |
| [`lib/core/router/`](lib/core/router/) | Routes for onboarding, the bottom navigation tabs, and feature screens. |
| [`lib/core/`](lib/core/) | Shared theme, reusable widgets, session timer, nutrition and readiness calculations, database definitions, and audio service. |
| [`lib/features/`](lib/features/) | Feature folders such as `train` and `recover`. Screens, widgets, and controllers live under `presentation/`. Domain models and repository interfaces live under `domain/` where applicable. |
| [`assets/`](assets/) | Images and icons, plus locations for fonts, data, and audio. Asset directories are registered in [`pubspec.yaml`](pubspec.yaml). |
| [`test/`](test/) and [`tool/`](tool/) | Widget tests, design frame mappings, a font download script, and a screenshot harness. |

Platform runners are included under `android/`, `ios/`, `web/`, `windows/`, `macos/`, and `linux/`. The current design and widget tests focus on phone layouts.

## Tests and visual review

```sh
flutter analyze
flutter test
flutter test test/mobile_interactions_test.dart
```

The widget tests cover routing, narrow phone layouts, large text, onboarding and assessment screens, profile editing, and recovery timers. See [`AGENTS.md`](AGENTS.md) for repository conventions.

The capture harness renders the screens and alternate states in the Figma frame map. The design uses Outfit, Barlow Condensed, and Lora. Run the font download script from PowerShell with internet access, then run the screenshot harness. [Figma frame map](tool/figma_screen_coverage.json)

```powershell
powershell -ExecutionPolicy Bypass -File tool/fetch_design_fonts.ps1
flutter test tool/visual_capture_test.dart --no-pub
```

Screenshots are saved to `build/visual_review/`. For a layout-only pass with substitute fonts, run `flutter test tool/visual_capture_test.dart --no-pub --dart-define=REVIEW_FALLBACK_FONTS=true`. Those captures go to `build/geometry_review/`.

## Project documentation

- [UI visual status](UI_VISUAL_STATUS.txt) records the latest documented review and outstanding device and typography checks.
- [Figma implementation plan](FIGMA_IMPLEMENTATION_PLAN.md) maps feature batches to the reference screens.
- [Flutter development plan](FLUTTER_DEVELOPMENT_PLAN.md) describes the product goals, calculation rules, and planned integrations.
