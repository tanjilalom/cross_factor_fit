# Cross Factor Fit — Comprehensive Flutter Development Plan

## 1. Project Overview & Guiding Principles

**Cross Factor Fit** is a faith-centered, premium health and fitness application designed specifically for middle-aged and older adults (with full support for individuals managing conditions like hypertension and diabetes).

* **Tagline:** *"Empower Your Purpose. Unravel The Factor."*
* **Target Audience:** Adults seeking sustainable physical and spiritual vitality. Requires large, legible typography, high-contrast controls, and intuitive navigation.
* **Tone & Brand:** Encouraging, kind, faith-based (KJV scriptures), zero body shaming, and strictly positive community interactions.
* **Visual Identity:** Pure black background (`#000000`), white text, silver/chrome accents (pill buttons, active tab indicators, progress rings), and soft greys for cards. No bright or neon accent colors.
* **Localization & Units:** Strictly US units (pounds, feet/inches, fluid ounces, miles) and English language.
* **Non-Goals / Explicit Out-of-Scope Items:**
  * No wearables (Apple Watch, Fitbit, Bluetooth HRM, HealthKit/Google Fit).
  * No camera/video features (no barcode scanner, no photo food recognition, no video analysis).
  * No free-text chat (preset cheer messages only).
  * No two-way voice AI (voice coach and guide are pre-recorded one-way audio files).
  * No push notifications (in-app notification inbox only).
  * Single monthly subscription tier only (via RevenueCat).

---

## 2. Recommended Flutter Technology Stack

| Layer | Recommended Package / Technology | Rationale |
| :--- | :--- | :--- |
| **Framework** | **Flutter 3.x / Dart 3.x** | Cross-platform (iOS and Android) single codebase. |
| **Architecture** | **Feature-First Clean Architecture** | Decoupled, maintainable structure where each tab/domain is modular. |
| **State Management** | **Riverpod (flutter_riverpod + riverpod_annotation)** | Compile-safe, testable, reactive state with seamless caching and dependency injection. |
| **Navigation** | **go_router** | Declarative routing supporting `StatefulShellRoute` for bottom tabs with preserved state, deep linking, and full-screen modals. |
| **Audio Playback** | **just_audio + audio_service** | High-performance audio player capable of background playback and lock-screen controls for Calm Soundscapes & Voice Coach. |
| **Screen Wakefulness**| **wakelock_plus** | Keeps screen on during Voice Coach workouts. |
| **Local Persistence** | **isar** or **drift** (SQLite) + **flutter_secure_storage** | Fast local storage for cached verses, soundscapes metadata, offline logs, and secure user tokens. |
| **Networking** | **dio** | Robust HTTP client with token refresh interceptors, logging, and timeout configurations. |
| **Celebrations** | **confetti** or **custom particle Canvas** | Custom fireworks burst engine for weight milestones. |
| **Monetization** | **purchases_flutter** | Official RevenueCat SDK for subscription lifecycle, paywalls, and receipt validation. |
| **Charts** | **fl_chart** | Clean, customizable dark-themed charts for 7/30/90-day analytics. |

---

## 3. Architecture & Project Directory Structure

```text
lib/
├── app.dart                        # MaterialApp entry, theme configuration, router config
├── main.dart                       # Entry point, dependency initialization
├── core/
│   ├── constants/                  # Color tokens (black, silver, greys), typography, asset paths
│   ├── database/                   # Local database (Drift/Isar) schemas & DAOs
│   ├── network/                    # Dio client, API interceptors, error handling
│   ├── services/
│   │   ├── audio_player_service.dart   # AudioService / JustAudio coordinator
│   │   ├── voice_coach_service.dart    # Rep counter audio sequence controller
│   │   └── midnight_reset_service.dart # Local timezone daily reset scheduler
│   ├── theme/                      # Pure dark theme, typography, component styles
│   └── utils/
│       ├── calculations.dart       # Mifflin-St Jeor, MET burn, BMI, Readiness algorithms
│       └── formatters.dart         # US unit formatters, dates
├── data/
│   ├── assets/
│   │   ├── kjv_verses_366.json     # Bundled 366 KJV daily scripture database
│   │   ├── audio/                  # Pre-recorded coach voices (male/female rep counts, cues)
│   │   └── soundscapes/            # 6-8 relaxing ambient music tracks
│   └── models/                     # Shared DTOs
└── features/
    ├── auth/                       # Login, Sign Up, Forgot Password
    ├── onboarding/                 # 5-step questionnaire, Health Disclaimer, Your Plan
    ├── home/                       # Dashboard, Daily Math ring, Verse of Day, Analytics
    ├── train/
    │   ├── workouts/               # Daily AI Workout, category moves, move details
    │   ├── voice_coach/            # Active workout screen, set/rep counter, voice switcher
    │   ├── workout_log/            # Add/Edit workout, MET calorie burn calculator
    │   └── challenges/             # Challenge of Day, custom challenges, cheers, leaderboard
    ├── fuel/
    │   ├── targets/                # Nutrition calculation, macro split bar, daily limits
    │   ├── meals/                  # 3/4/5 meal breakdown, portion guide, diabetic meal plan
    │   ├── food_log/               # Log food, AI text meal parsing, recent/favorites
    │   └── water/                  # Water tracker (+8, +16, +24 oz, custom, undo)
    ├── recover/
    │   ├── readiness/              # 100-point daily questionnaire, score indicator, history
    │   ├── calm/                   # Breathing circle (Box, 4-7-8, Calm reset), soundscapes
    │   └── journal/                # Private mood & gratitude reflection log
    ├── profile/                    # Profile edit, BMI feedback, milestones & fireworks
    ├── subscription/               # RevenueCat monthly paywall, restore purchases
    └── notifications/              # In-app inbox for challenge invites & cheers
```

---

## 4. Exact Calculations & Mathematical Engine

All logic will be consolidated in `lib/core/utils/calculations.dart` with dedicated unit test coverage:

### 1. Daily Calorie Target (Mifflin-St Jeor)
* **BMR Calculation:**
  $$\text{Men: } 10 \times \text{kg} + 6.25 \times \text{cm} - 5 \times \text{age} + 5$$
  $$\text{Women: } 10 \times \text{kg} + 6.25 \times \text{cm} - 5 \times \text{age} - 161$$
  *(Where $\text{kg} = \text{lb} \times 0.4536$ and $\text{cm} = \text{inches} \times 2.54$)*
* **Activity Multipliers:**
  * Sedentary: $\times 1.2$
  * Lightly active: $\times 1.375$
  * Moderately active: $\times 1.55$
  * Very active: $\times 1.725$
  * Elite athlete: $\times 1.9$
* **Goal Adjustment:**
  * Fat loss: $-500\text{ kcal}$
  * Muscle gain: $+300\text{ kcal}$
  * Maintain / others: $+0\text{ kcal}$
  * **Safety Floor:** Minimum $1,500\text{ kcal}$ (Men), $1,200\text{ kcal}$ (Women).

### 2. Macronutrient Allocations
* **Standard:** $34\%$ Protein, $41\%$ Carbs, $25\%$ Fat
* **DASH / Hypertension:** $20\%$ Protein, $55\%$ Carbs, $25\%$ Fat
* **Diabetic:** $30\%$ Protein, $40\%$ Carbs, $30\%$ Fat
* **Gram conversion:** Protein & Carbs = $\text{Calories} / 4$, Fat = $\text{Calories} / 9$.

### 3. Daily Limits
| Focus | Sodium Cap | Potassium Target | Fiber Target | Fluid Target |
| :--- | :--- | :--- | :--- | :--- |
| **Standard** | $2,300\text{ mg}$ | Men: $3,400\text{ mg}$ / Women: $2,600\text{ mg}$ | Men: $38\text{ g}$ / Women: $25\text{ g}$ | Men: $122\text{ fl oz}$ / Women: $91\text{ fl oz}$ |
| **DASH** | $1,500\text{ mg}$ | $4,700\text{ mg}$ | $40\text{ g}$ | Men: $122\text{ fl oz}$ / Women: $91\text{ fl oz}$ |
| **Diabetic** | $2,300\text{ mg}$ | Men: $3,400\text{ mg}$ / Women: $2,600\text{ mg}$ | $40\text{ g}$ | Men: $122\text{ fl oz}$ / Women: $91\text{ fl oz}$ |

### 4. Daily Math
$$\text{Calories Left} = \text{Daily Goal} - \text{Calories Eaten} + \text{Calories Burned}$$
*(Resets automatically at midnight in the user's local timezone)*

### 5. Workout Calorie Burn (MET Formula)
$$\text{Burned} = \text{Activity Value} \times \text{Weight (kg)} \times \text{Duration (hours)}$$
* *Activity Values:* Warm-up (3.0), Tai Chi (3.0), Conditioning (6.0), CrossFit/HIIT (8.0), Run (9.8), Ruck run (7.5), Walk/Hike (6.0), Swim (7.0), Treadmill (6.0), Elliptical (5.0), Strength (5.0), Other (4.0).

### 6. Readiness Score (Total / 100)
* **Sleep:** $7+\text{ hrs} = 30$, $6\text{ hrs} = 22$, $5\text{ hrs} = 14$, $<5\text{ hrs} = 6$.
* **Last Meal Before Bed:** $3+\text{ hrs} = 10$, otherwise $4$.
* **Soreness & Stress:** $20\text{ pts}$ each ($1 = 20\text{ pts}$, $2 = 15$, $3 = 10$, $4 = 5$, $5 = 0$).
* **Gut Comfort:** Up to $10\text{ pts}$.
* **Water Target Met:** Up to $10\text{ pts}$.
* **Classification:** $75+ \rightarrow$ "Ready", $50\text{--}74 \rightarrow$ "Steady", $<50 \rightarrow$ "Take it easy" *(automatically scales down AI workout intensity to Low)*.

### 7. Weight Milestone Celebrations
* First $1\text{ lb}$ towards goal: Small burst.
* Every $5\text{ lb}$: Medium celebration.
* Every $10\text{ lb}$: Large fireworks.
* Goal weight reached: Full-screen fireworks finale with a celebratory scripture verse.

---

## 5. Development Phases & Implementation Roadmap

```mermaid
graph TD
    P1[Phase 1: Setup & Design Tokens] --> P2[Phase 2: Auth & Onboarding Flow]
    P2 --> P3[Phase 3: Tab 1 - Home & Analytics]
    P3 --> P4[Phase 4: Tab 2 - Train & Voice Coach]
    P4 --> P5[Phase 5: Tab 3 - Fuel & AI Food Log]
    P5 --> P6[Phase 6: Tab 4 - Recover & Calm Audio]
    P6 --> P7[Phase 7: Tab 5 - Profile & Milestones]
    P7 --> P8[Phase 8: RevenueCat & In-App Paywall]
    P8 --> P9[Phase 9: Backend Integration & VPS Setup]
    P9 --> P10[Phase 10: QA & Store Readiness]
```

### Phase 1: Environment Setup & Core Architecture
* Initialize Flutter project with standard Android & iOS configurations.
* Setup Theme system:
  * Pure black background (`#000000`), card grey (`#141414`), border grey (`#262626`), silver accent (`#E0E0E0`).
  * Custom typography: Condensed bold for headers, clean sans-serif for UI, serif italic for scriptures.
* Implement the pure Dart calculation engine (`calculations.dart`) with comprehensive unit tests.
* Bundle static resources (366 KJV scriptures JSON, placeholder soundscape/voice assets).

### Phase 2: Authentication & Onboarding
* Email & password signup, login, forgot password flows with input validation.
* 5-step onboarding wizard:
  1. Nickname, Age, Gender.
  2. Height (ft/in), Current Weight (lb), Goal Weight (lb).
  3. Activity level (5 levels with descriptions).
  4. Fitness goal & Body goal.
  5. Nutrition focus (Standard, DASH, Diabetic).
* Mandatory Health Disclaimer screen with user agreement.
* "Your Plan" summary presentation before entering Home.

### Phase 3: Bottom Navigation & Home Tab
* Persistent 5-tab shell using `go_router`.
* Home Dashboard:
  * Dynamic greeting by time of day + nickname + avatar link to Profile.
  * Verse of the Day card with share dialog (midnight auto-cycle).
  * Daily Math Calorie Ring widget (animated circular progress, goal, eaten, burned).
  * Quick metric cards (Weight with target, Water today vs fluid goal, Readiness score/log).
  * Today's Training card with instant start button.
  * Challenge of the Day preview card.
* Analytics Screen: 7, 30, and 90-day interactive charts (weight trend, calories, workouts, streaks).

### Phase 4: Train Tab & Voice Coach
* Section Switcher: Workouts / Coach / Log / Challenges.
* **Workouts:** AI pick for today + categories (Warm-up, CrossFit, Conditioning, Tai Chi) + intensity filter.
* **Voice Coach Session:**
  * Screen lock prevention (`WakelockPlus`).
  * Set/Rep selection (default 3 sets of 10 reps, 60s rest).
  * Pre-recorded female/male audio sequence manager: "Get ready", rep counting cadence, "Set complete", rest countdown, "Workout complete".
  * Automatic post-workout save to Workout Log.
* **Workout Log:** Log past activity with MET calorie calculation, editing, and history view.
* **Challenges & Community:**
  * Daily challenge card with participant count and countdown.
  * Leaderboard with user highlight.
  * Custom challenge creator (run, ruck, swim, treadmill).
  * Member search & invite mechanism.
  * Preset cheering system (strictly preset positive cards, no open text) + member blocking.

### Phase 5: Fuel Tab & Food Logging
* Section Switcher: Targets / Meals / Food Log.
* **Targets Screen:** Editable goal/activity sliders, dynamic macro split bar, clinical limits (Sodium, Potassium, Fiber, Fluid).
* **Meals Screen:** 3, 4, or 5 meal distribution with visual portion guides (oz protein, cups grains, tbsp oil/avocado, cups greens) and Diabetic meal guide.
* **Food Log:**
  * Meal slots: Breakfast, Lunch, Dinner, Snack.
  * AI text input ("2 eggs and a slice of toast") calling backend parser to return structured macros for confirmation.
  * Manual food entry, favorites, and recent foods.
  * Water tracker with fast-log buttons (+8, +16, +24 oz) and undo functionality.

### Phase 6: Recover Tab & Calm Soundscapes
* Section Switcher: Readiness / Calm / Journal.
* **Readiness:** Daily survey assessing sleep, bedtime meal gap, soreness, stress, gut comfort, auto-syncing logged water/fiber. Produces 0–100 score and modifies workout recommendations.
* **Calm Space:**
  * Interactive breathing circle for Box Breathing, 4-7-8, and Calm Reset.
  * Pre-recorded calming guide voice synchronization.
  * Background soundscape audio player (`audio_service`) supporting 6–8 calming wave tracks playing even when device is locked.
* **Journal:** Private gratitude and mood logs with emoji indicators and chronological history.

### Phase 7: Profile, Weight Milestones & Fireworks
* Avatar selector (12+ emoji avatars or photo upload).
* Profile metrics editor (recalculates all targets on save).
* BMI gauge with compassionate, positive messaging.
* Interactive weight milestone progress bar with confetti/particle fireworks animations.
* Settings: Audio preferences (voice gender, sound toggles), Privacy policy, Terms, Log out, and GDPR/App Store compliant Account Deletion.

### Phase 8: Monetization & RevenueCat Integration
* Configuration of single monthly subscription tier.
* Premium gate overlay / upgrade paywall for restricted features.
* Restore purchases and subscription status check on app resume.
* Default free features vs premium features mapping.

### Phase 9: Hostinger VPS Backend (Node.js + MySQL)
* Authentication endpoints (JWT based, Bcrypt password hashing).
* Cron jobs running at midnight UTC/local to generate:
  * Daily AI workout pool.
  * Daily Community Challenge.
* OpenAI proxy endpoints (secured on server; mobile app never holds OpenAI keys) for text-to-macros food parsing.
* Data sync endpoints for workouts, food logs, readiness, journal, challenges, and cheer notifications.

### Phase 10: Testing & Release Readiness Checklist
* Account deletion end-to-end verification.
* Apple App Store & Google Play Store guidelines verification (Guideline 5.1.1 Data Collection & Deletion, In-App Purchase terms).
* Responsiveness test across small and large screens (including enlarged system font scaling).
* Audio playback verification during screen sleep / lock state.
