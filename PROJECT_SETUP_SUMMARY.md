# Cross Factor Fit — Project Setup & Architecture Summary

**Date:** October 29, 2026  
**Status:** Mobile UI improvements saved; direct Figma visual verification pending  
**Workspace:** `g:/Flutter_Project/Cross_Factor_Fit`

---

## Current work handoff

All Flutter source changes and tests from this session are saved in this workspace. The sections below this handoff describe the original architecture setup; they are not evidence of completed service integrations.

### Completed in this session

- Fixed Train setup and locked-screen routes, coach phase query parameters, and state updates between the nine coach variants.
- Applied shared minimum safe-area clearances (50px top, 26px bottom) and repaired layouts for narrow and short phones, including alternate tabs and completed challenges.
- Matched the six onboarding slides to the written tracker order and implemented the missing personal-coach meal-plan generation preview.
- Added macro sliders with a 100% total and session state, profile date of birth and weight fields, form validation, and profile/overview updates.
- Added working meditation and breathing session clocks with pause, resume, reset, and completion states, plus a recovery reflection/gratitude sheet.
- Added password visibility/validation, subscription action controls, and a responsive scanner preview with manual food search. Unconnected services report that they are unavailable.
- Replaced the obsolete counter test and added mobile UI regression tests in `test/widget_test.dart` and `test/mobile_interactions_test.dart`.
- Updated `FIGMA_IMPLEMENTATION_PLAN.md`: all 82 entries have corresponding files, with status labeled **UI built** rather than claiming verified visual fidelity.

### Last validation

- 15 Flutter widget tests passed.
- Dart analysis reported no issues.
- Dart formatting checks passed.
- Screen checks cover 320x568 and 390x844 layouts, onboarding, seven assessment pages, nine coach states, alternate Train tabs, locked Fuel/Recover states, notification preferences, enlarged session text, and the new interactions.

The Flutter launcher encounters SDK ownership restrictions here. The successful commands used the cached tools directly:

```powershell
$env:FLUTTER_SUPPRESS_ANALYTICS = 'true'
$env:DART_SUPPRESS_ANALYTICS = 'true'
$env:CI = 'true'
& 'G:/Android/flutter/bin/cache/dart-sdk/bin/dart.exe' analyze
& 'G:/Android/flutter/bin/cache/dart-sdk/bin/dart.exe' format --output=none --set-exit-if-changed lib test
& 'G:/Android/flutter/bin/cache/dart-sdk/bin/dart.exe' 'G:/Android/flutter/bin/cache/flutter_tools.snapshot' --suppress-analytics --no-version-check test --no-pub
```

### Resume with the actual Figma design

The user's next requested task is to compare the rendered Flutter screens against the actual Figma frames and fix visual mismatches. Exact visual matching has **not** been verified.

- Design: https://www.figma.com/design/YEVTwc67GHEjMch0oF5JkY?node-id=2005-6
- File: `Cross Factor Fit V1.1`; page: `Final Screens for developers` (`2005:6`).
- The user confirmed connecting Figma. Plugin discovery confirmed it is installed, and its skills became available, but no Figma design-reading tools were exposed to this existing chat. Do not ask the user to install it again; discover the available tools in the new session and verify file access.
- Read the `figma:figma-design-to-code` skill before requesting design context. Request screenshots and high-fidelity context for the frames, render the app at the same viewport dimensions, and compare fonts, spacing, colors, assets, and component geometry. Use the existing tracker to organize the work; file existence and passing widget tests alone do not establish visual matching.
- Direct shell access to the Figma REST API failed to connect in this environment. No personal access token was provided or saved.

Production authentication, persistent data, billing, scanning, and audio integrations remain unfinished. Profile, macros, and reflections currently retain edits only during the active session.

This checkout has no `.git` directory. Work is saved as local files; no commit was created.

---

## 1. Selected Technology Stack

| Concern | Selected Technology | Purpose & Implementation |
| :--- | :--- | :--- |
| **Framework** | **Flutter 3.x / Dart 3.x** | Cross-platform (iOS and Android) codebase. |
| **Architecture** | **Feature-First Clean Architecture** | Modular domains containing `data/`, `domain/`, and `presentation/` layers. |
| **State Management** | **Riverpod (`flutter_riverpod`)** | Root wrapped in `ProviderScope`, state handled via compile-safe reactive providers. |
| **Routing & Navigation** | **GoRouter (`go_router`)** | `StatefulShellRoute.indexedStack` maintaining persistent state across the 5 bottom navigation tabs, plus modal routing for Onboarding, Auth, and Paywalls. |
| **Local Persistence** | **Drift (SQLite) + Secure Storage** | Type-safe offline relational database for KJV verses, workout logs, food logs, daily readiness entries, and private journals. |
| **Audio Engine** | **`just_audio` + `audio_service`** | Dual-player audio engine with background playback and lock-screen controls for Calm Soundscapes and Voice Coach announcements. |
| **Screen Wakefulness** | **`wakelock_plus`** | Prevents device screen timeout during active workout sessions. |
| **Monetization** | **RevenueCat (`purchases_flutter`)** | Native in-app subscription lifecycle management for the single monthly tier. |
| **Celebrations & UI** | **`confetti` + `fl_chart` + `flutter_svg`** | Milestone weight celebrations (fireworks) and 7/30/90-day progress charts. |

---

## 2. Visual Design System & Tokens

Implemented according to the client specification:
* **Background:** Pure black (`#000000`) across all screens.
* **Accents:** Silver/chrome (`#E5E5EA`, `#D1D1D6`, `#8E8E93`) as the only accent color. Strictly no neon or bright colors.
* **Cards & Surfaces:** Soft greys (`#141414`, `#1C1C1E`) with subtle borders (`#2C2C2E`).
* **Typography:**
  * **Brand Logo:** Blackletter (Old English) font with gothic cross for the "t".
  * **Headings & Numbers:** Bold condensed styling.
  * **General UI:** Clean modern sans-serif with large readable text and large tap targets (minimum 56px height for older adults).
  * **Bible Verses:** Elegant italic serif (`Georgia`).

---

## 3. Mathematical & Domain Logic Implemented

Consolidated in `lib/core/utils/calculations.dart`:
1. **Mifflin-St Jeor BMR & TDEE:**
   * Men: $10 \times \text{kg} + 6.25 \times \text{cm} - 5 \times \text{age} + 5$
   * Women: $10 \times \text{kg} + 6.25 \times \text{cm} - 5 \times \text{age} - 161$
   * Multipliers: Sedentary (1.2), Lightly Active (1.375), Moderately Active (1.55), Very Active (1.725), Elite Athlete (1.9).
   * Calorie floors: Minimum 1,500 kcal (men), 1,200 kcal (women).
2. **Macronutrient Split (Grams):**
   * Standard: 34% Protein, 41% Carbs, 25% Fat.
   * DASH / Hypertension: 20% Protein, 55% Carbs, 25% Fat.
   * Diabetic: 30% Protein, 40% Carbs, 30% Fat.
3. **Clinical Daily Limits:**
   * Sodium Cap, Potassium Target, Fiber Target, Fluid Target (oz).
4. **Daily Math:**
   $$\text{Calories Left} = \text{Daily Goal} - \text{Calories Eaten} + \text{Calories Burned}$$
5. **Workout MET Calorie Burn:**
   $$\text{Burned} = \text{Activity Value} \times \text{Weight (kg)} \times \text{Hours}$$
6. **Portion Guide:** Lean meat/fish (protein / 7), Grains/tubers (carbs / 40), Olive oil (fat / 14), Avocado conversion.
7. **BMI & Kind Messages:** Compassionate encouragement without body shaming.
8. **100-Point Daily Readiness Algorithm:** Sleep (up to 30), Last meal 3h before bed (10), Soreness (up to 20), Stress (up to 20), Gut (up to 10), Water target (10). Outputs Ready ($\ge 75$), Steady ($50\text{--}74$), or Take it easy ($< 50$).

---

## 4. Complete Project File Structure

```text
Cross_Factor_Fit/
├── FLUTTER_DEVELOPMENT_PLAN.md      # Master 10-phase development plan & feature roadmap
├── PROJECT_SETUP_SUMMARY.md         # This summary of initialized files & tech stack
├── pubspec.yaml                     # Dependencies, assets, and build runner setup
│
├── assets/
│   ├── audio/
│   │   ├── coach/                   # Pre-recorded coach voice files (.gitkeep)
│   │   └── soundscapes/             # Calming ambient music tracks (.gitkeep)
│   ├── data/                        # 366 KJV scriptures JSON (.gitkeep)
│   ├── icons/                       # SVG icon assets (.gitkeep)
│   └── images/                      # Image assets (.gitkeep)
│
└── lib/
    ├── app.dart                     # MaterialApp.router with GoRouter & dark theme
    ├── main.dart                    # App entrypoint with ProviderScope & dark overlay
    │
    ├── core/
    │   ├── constants/
    │   │   └── app_constants.dart   # App title, tagline, health & nutrition disclaimers
    │   ├── database/
    │   │   └── app_database.dart    # Drift SQLite database schema (Verses, Workouts, Food, Readiness, Journal)
    │   ├── router/
    │   │   └── app_router.dart      # GoRouter configuration with StatefulShellRoute for 5 tabs
    │   ├── services/
    │   │   └── audio_player_service.dart # Dual audio player engine (Soundscapes + Coach cues)
    │   ├── theme/
    │   │   ├── app_colors.dart      # Pure black (#000000), silver primary, greys
    │   │   ├── app_theme.dart       # ThemeData (pill buttons, rounded cards, dark palette)
    │   │   └── app_typography.dart  # Big numbers, sans-serif body, italic serif scriptures
    │   └── utils/
    │       └── calculations.dart    # Pure Dart calculations engine (Mifflin-St Jeor, MET, BMI, Readiness)
    │
    └── features/
        ├── auth/
        │   ├── domain/
        │   │   ├── models/user_account.dart
        │   │   └── repositories/auth_repository.dart
        │   └── presentation/
        │       └── controllers/auth_controller.dart
        ├── home/
        │   ├── domain/
        │   │   ├── models/daily_math.dart
        │   │   └── models/daily_verse.dart
        │   └── presentation/
        │       └── screens/home_screen.dart # Top greeting, Verse of Day card, Daily Math card
        ├── train/
        │   └── presentation/screens/train_screen.dart # Workouts, Coach, Log, Challenges
        ├── fuel/
        │   └── presentation/screens/fuel_screen.dart   # Targets, Meals, Food Log
        ├── recover/
        │   └── presentation/screens/recover_screen.dart # Readiness, Calm, Journal
        ├── profile/
        │   └── presentation/screens/profile_screen.dart # Profile, Milestones, Settings
        ├── shell/
        │   └── presentation/screens/main_shell_screen.dart # 5-tab persistent bottom bar
        ├── onboarding/
        │   └── presentation/screens/onboarding_screen.dart # 5-step onboarding flow
        ├── subscription/
        │   └── presentation/screens/subscription_screen.dart # RevenueCat paywall screen
        └── notifications/
            └── presentation/screens/notifications_screen.dart # In-app inbox (invites & cheers)
```

---

## 5. Next Steps

1. **Receive UI Design:** Once the UI screens, Figma files, or assets arrive, each screen component will be styled to match the exact visual specs.
2. **Execute build_runner:** Run `dart run build_runner build` when ready to generate Drift and Riverpod code.
3. **Populate Assets:** Add the 366 KJV scripture JSON and pre-recorded audio voice files into `assets/`.
