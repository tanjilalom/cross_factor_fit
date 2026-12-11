# Repository Guidelines

## Project Structure & Module Organization

Cross Factor Fit is a Flutter application. `lib/main.dart` is the entry point, and `lib/app.dart` configures the app. Shared routing, themes, database definitions, services, utilities, and widgets live in `lib/core/`. Product modules live in `lib/features/`, including auth, onboarding, home, train, fuel, recover, subscription, and profile. Keep screens and widgets under each feature's `presentation/` directory, and models and repository interfaces under `domain/` where applicable.

Tests live in `test/`. Images, icons, data, and audio belong in `assets/`; register new asset directories in `pubspec.yaml`. Platform projects are in `android/`, `ios/`, `web/`, and `windows/`. Consult the implementation plans at the repository root for design context.

## Build, Test, and Development Commands

Run commands from the repository root with Flutter installed:

- `flutter pub get`: install dependencies from `pubspec.yaml` and the lockfile.
- `flutter run -d <device-id>`: launch locally; use `flutter devices` to find targets.
- `dart format lib test`: format Dart source and tests.
- `flutter analyze`: run static analysis and configured Flutter lints.
- `flutter test`: run the full test suite.
- `flutter test test/batch_one_auth_test.dart`: run authentication flow tests.
- `flutter build apk`: build an Android release APK with the Android toolchain installed.

## Coding Style & Naming Conventions

Use two-space indentation and `dart format`. Follow `flutter_lints`, configured in `analysis_options.yaml`. Name files and directories in `snake_case`, classes in `UpperCamelCase`, and methods and variables in `lowerCamelCase`. Reuse `lib/core/theme/` values and shared widgets. Follow existing Riverpod state management and GoRouter navigation patterns.

## Testing Guidelines

Use `flutter_test` and name test files `*_test.dart`. Existing widget tests cover splash, onboarding, authentication validation, navigation, and keyboard layouts. Add regression tests for changed behavior, including small-screen interactions when relevant. Dispose routers and restore test surface sizes during teardown. No numeric coverage threshold is configured; run `flutter test --coverage` when coverage reporting is useful.

## Commit & Pull Request Guidelines

Git history is unavailable in this checkout, so no existing commit convention can be verified. Use concise, imperative subjects such as `Fix signup email validation`. Keep changes focused. Include a PR description, related issue links when available, validation results, and screenshots for visual changes. Exclude generated build output and local credentials.
