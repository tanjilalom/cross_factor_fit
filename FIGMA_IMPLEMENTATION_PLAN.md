# Cross Factor Fit V1.1 — 1:1 Figma Implementation Plan & Tracker

**Figma File:** `Cross Factor Fit V1.1` (`YEVTwc67GHEjMch0oF5JkY`)  
**Target Page:** `Final Screens for developers` (`node-id: 2005:6`)  
**Total Frames / Nodes:** 82  
**Designer Guidelines (`2221:23793` - Important):**
- Top status bar clearance: `50px` (`SafeArea`)
- Bottom navigation bar clearance: `26px`
- Horizontal screen margin: `12px` (or `20px–24px` where explicitly designed on auth/onboarding cards)
- Strictly 1:1 visual fidelity with Figma colors, typography, cards, borders, and icons.

---

## Implementation verification (2026-10-29)

The 82 entries below track UI coverage. **UI built** means the screen or component exists; it does not certify pixel-perfect matching or completed backend integration. The live Figma file could not be accessed, so this pass implements the written specifications and uses the existing local image assets.

This pass completes or repairs:
- The six onboarding slides in the recorded order, including the personal coach's 0% meal-plan generation ring; corrected the meal and macro slide file mappings below.
- Train setup and locked-screen navigation, plus coach phase query parameters and updates between all nine states.
- Shared 50px top and 26px bottom minimum clearances, with larger device safe areas preserved.
- Adaptive headers, cards, controls, charts, and session layouts for narrow and short phones.
- Macro sliders that maintain a 100% total and retain their values during the current session.
- Profile date of birth, weight, validation, save action, and matching profile/overview values during the current session.
- Meditation countdown and breathing phases, with pause, resume, reset, and completion states.
- Recovery reflection and gratitude entry, with session-only retention.
- Password visibility and validation, subscription action controls, and a responsive scanner preview with manual food search.

Validation covers the registered screens at 320x568 and 390x844, all six onboarding slides, all seven assessment pages, nine coach states, Train tabs, completed challenges, locked Fuel/Recover states, notification preferences, session controls, enlarged session text, profile edits, macro adjustments, and reflections. See `test/widget_test.dart` and `test/mobile_interactions_test.dart`.

Results: 15 Flutter widget tests passed; Dart analysis reported no issues; Dart formatting checks passed. Validation used the installed Dart executable and Flutter tool snapshot directly because the Flutter launcher encounters SDK ownership restrictions in this environment.

Still required: visual comparison with the live Figma frames or exported reference screenshots, device review, production authentication, persistent data, billing, camera/AI scanning, and audio assets/playback integration. Scanner, subscription, and password actions report unavailable services instead of claiming success.

---

## Batch 1: Splash, Onboarding, Auth & Initial Assessment (Frames 1–19)

| # | Figma Frame Name | Node ID | Description | Target File / Widget | Status |
| :- | :--- | :--- | :--- | :--- | :---: |
| 1 | `Splash` | `2219:10291` | Splash screen with Cross Factor Gothic Emblem, "Let's move", "Already a user", EN pill | `lib/features/onboarding/presentation/screens/splash_screen.dart` | [x] UI built |
| 2 | `Cross Factor Gothic Emblem 1` | `2333:1790` | Gothic Cross Factor Fit brand emblem asset | `lib/core/widgets/cross_factor_logo.dart` | [x] UI built |
| 3 | `Onboarding` (1) | `2219:13596` | "A week of meals, built around you" (Herb chicken & peas card) | `lib/features/onboarding/presentation/widgets/onboarding_step2_view.dart` | [x] UI built |
| 4 | `Onboarding` (2) | `2219:13635` | "Master your macros for nutritional balance" (Nutrition Facts card) | `lib/features/onboarding/presentation/widgets/onboarding_step3_view.dart` | [x] UI built |
| 5 | `Onboarding` (3) | `2219:13705` | "Scan every meal easily with AI calorie tracker" (AI recognized scanner preview) | `lib/features/onboarding/presentation/widgets/onboarding_step4_view.dart` | [x] UI built |
| 6 | `Onboarding` (4) | `2219:13759` | "Scanned in 1.2s — Salmon Green Salad" | `lib/features/onboarding/presentation/widgets/onboarding_step_scanned_view.dart` | [x] UI built |
| 7 | `Onboarding` (5) | `2219:13825` | "All in one place — Your Personal Coach" (0% Generating meal plan ring) | `lib/features/onboarding/presentation/widgets/onboarding_step5_view.dart` | [x] UI built |
| 8 | `Onboarding` (6) | `2219:13953` | "Smart personalized meal plan — Lose weight -6 kg in 12 weeks" | `lib/features/onboarding/presentation/widgets/onboarding_step1_view.dart` | [x] UI built |
| 9 | `Create account` (Sign up) | `2219:13183` | "Sign up — Let's make it official" | `lib/features/auth/presentation/screens/sign_up_screen.dart` | [x] UI built |
| 10 | `Create account` (Log in) | `2219:13219` | "Welcome back — Log in to continue your plan" | `lib/features/auth/presentation/screens/login_screen.dart` | [x] UI built |
| 11 | `Create account` (Verify) | `2219:13257` | "Verify your email — Check your inbox" | `lib/features/auth/presentation/screens/verify_email_screen.dart` | [x] UI built |
| 12 | `Create account` (Reset) | `2219:13289` | "Reset password — Having trouble remembering your password?" | `lib/features/auth/presentation/screens/reset_password_screen.dart` | [x] UI built |
| 13 | `Assessment` (1/6 About you) | `2219:13318` | "About you — First, the basics" | `lib/features/onboarding/presentation/widgets/questionnaire_step1_view.dart` | [x] UI built |
| 14 | `Assessment` (2/6 Body) | `2219:13365` | "Body — Your numbers, your secret" | `lib/features/onboarding/presentation/widgets/questionnaire_step2_view.dart` | [x] UI built |
| 15 | `Assessment` (3/6 Activity) | `2219:13419` | "Activity level — How active are you" | `lib/features/onboarding/presentation/widgets/questionnaire_step3_view.dart` | [x] UI built |
| 16 | `Assessment` (Equipment) | `2273:1744` | "Training equipment's — How you want to do your trainuing" | `lib/features/onboarding/presentation/widgets/questionnaire_step_equipment_view.dart` | [x] UI built |
| 17 | `Assessment` (4/6 Goals) | `2219:13468` | "Goals — What would you like to achieve?" | `lib/features/onboarding/presentation/widgets/questionnaire_step4_view.dart` | [x] UI built |
| 18 | `Assessment` (5/6 Nutrition) | `2219:13523` | "Nutrition focus — Eating well" | `lib/features/onboarding/presentation/widgets/questionnaire_step5_view.dart` | [x] UI built |
| 19 | `Assessment` (6/6 Disclaimer)| `2219:13561` | "Health disclaimer — Your safety comes first" | `lib/features/onboarding/presentation/widgets/questionnaire_step6_view.dart` | [x] UI built |

---

## Batch 2: Home Dashboard, Navigation Shell & Notifications (Frames 20, 58–59)

| # | Figma Frame Name | Node ID | Description | Target File / Widget | Status |
| :- | :--- | :--- | :--- | :--- | :---: |
| 20 | `Home` | `2219:14515` | Full Home Dashboard ("Good Morning, Enam", Pro badge, Daily wellness, Today's workout, Macro/Calorie rings, Hydration, Weight, Verse of the day, Challenges, Analytics) | `lib/features/home/presentation/screens/home_screen.dart` | [x] UI built |
| 58 | `Notification` (Inbox) | `2219:21447` | Notification screen — Inbox tab + Preferences (General) | `lib/features/notifications/presentation/screens/notifications_screen.dart` | [x] UI built |
| 59 | `Notification` (All) | `2219:21547` | Notification screen — Inbox tab (All filter) | `lib/features/notifications/presentation/screens/notifications_screen.dart` | [x] UI built |

---

## Batch 3: Train Tab & AI Voice Coach (Frames 21–36, 61)

| # | Figma Frame Name | Node ID | Description | Target File / Widget | Status |
| :- | :--- | :--- | :--- | :--- | :---: |
| 21 | `Ai Voice Coach` (Onboarding/Setup) | `2219:19559` | "Let AI build your plan — Tell the coach your goal and health details" | `lib/features/train/presentation/screens/ai_coach_setup_screen.dart` | [x] UI built |
| 22 | `Ai Voice Coach` (Tab 1) | `2219:19647` | Train main screen — Workouts / AI Coach view (variant 1) | `lib/features/train/presentation/screens/train_screen.dart` | [x] UI built |
| 23 | `Ai Voice Coach` (Tab 2) | `2219:19803` | Train main screen — Workouts / AI Coach view (variant 2) | `lib/features/train/presentation/screens/train_screen.dart` | [x] UI built |
| 24 | `Ai Voice Coach` (Tab 3) | `2219:19911` | Train main screen — Log / History view | `lib/features/train/presentation/screens/train_screen.dart` | [x] UI built |
| 25 | `Ai Voice Coach` (Tab 4) | `2281:2071` | Train main screen — Challenges / Community view | `lib/features/train/presentation/screens/train_screen.dart` | [x] UI built |
| 26 | `Assessment` (Move Detail) | `2219:20011` | Workout Move Detail ("Unlock full lower-body power...", Quads, Glutes, Core, "Start with Coach") | `lib/features/train/presentation/screens/workout_detail_screen.dart` | [x] UI built |
| 27 | `Assessment` (Set/Rep Config) | `2219:20082` | Barbell Back Squat & Pulse — Set/Rep configuration ("AI suggests 3 sets x 10 reps · rest 60s") | `lib/features/train/presentation/screens/workout_setup_screen.dart` | [x] UI built |
| 28 | `Assessment` (Active Coach 1) | `2219:20193` | Active Voice Coach Session — Ready / Starting state | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 29 | `Assessment` (Active Coach 2) | `2273:1943` | Active Voice Coach Session — Voice waveform / Counting state | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 30 | `Assessment` (Active Coach 3) | `2219:20287` | Active Voice Coach Session — In-progress state | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 31 | `Assessment` (Active Coach 4) | `2219:20379` | Active Voice Coach Session — Reps 2 of 10 ("Mark set done") | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 32 | `Assessment` (Active Coach 5) | `2219:20469` | Active Voice Coach Session — Rest countdown state | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 33 | `Assessment` (Active Coach 6) | `2219:21314` | Active Voice Coach Session — Paused / Controls state | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 34 | `Assessment` (Active Coach 7) | `2219:20575` | Active Voice Coach Session — Set transition state | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 35 | `Assessment` (Active Coach 8) | `2219:20668` | Active Voice Coach Session — Next set ready | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 36 | `Assessment` (Active Coach 9) | `2219:20765` | Active Voice Coach Session — Workout summary / Complete | `lib/features/train/presentation/screens/active_coach_screen.dart` | [x] UI built |
| 61 | `Voice coach locked` | `2219:15277` | Train Tab — Locked feature ("AI voice coach — Buy Premium") | `lib/features/train/presentation/screens/train_locked_view.dart` | [x] UI built |

---

## Batch 4: Fuel / Food Tab (Frames 37–41, 62)

| # | Figma Frame Name | Node ID | Description | Target File / Widget | Status |
| :- | :--- | :--- | :--- | :--- | :---: |
| 37 | `Food` | `2219:15794` | Fuel Main Dashboard (Calories Eaten/Target, Hydration 38%, Macro split, Meal slots, Recipes) | `lib/features/fuel/presentation/screens/fuel_screen.dart` | [x] UI built |
| 38 | `Assessment` (Update Diet Plan) | `2219:16285` | "Update Diet Plan — AI uses these details to calculate your calorie..." | `lib/features/fuel/presentation/screens/update_diet_plan_screen.dart` | [x] UI built |
| 39 | `Assessment` (Recipe Detail) | `2219:16369` | "Recipe — Masoor Dal & Roti" (Ingredients, instructions, macros) | `lib/features/fuel/presentation/screens/recipe_detail_screen.dart` | [x] UI built |
| 40 | `Assessment` (Search Food) | `2219:16455` | "Search Food — Popular / Recent foods list" | `lib/features/fuel/presentation/screens/search_food_screen.dart` | [x] UI built |
| 41 | `Assessment` (Food Scanner) | `2219:16675` | AI Food Scanner View ("Place the food inside the square") | `lib/features/fuel/presentation/screens/food_scanner_screen.dart` | [x] UI built |
| 62 | `Food locked` | `2219:15416` | Fuel Tab — Locked state ("Buy Premium" overlay on Fuel features) | `lib/features/fuel/presentation/screens/fuel_locked_view.dart` | [x] UI built |

---

## Batch 5: Recover Tab, Tutorials, Meditation, Breathing & Sleep Log (Frames 42–57, 60)

| # | Figma Frame Name | Node ID | Description | Target File / Widget | Status |
| :- | :--- | :--- | :--- | :--- | :---: |
| 42 | `Recovery` (1) | `2219:16865` | Recover Main Screen — Morning ritual ("Start your day", Breathe, Meditate, Soundscapes, Sleep) | `lib/features/recover/presentation/screens/recover_screen.dart` | [x] UI built |
| 43 | `Recovery` (2) | `2219:17275` | Recover Main Screen — Evening ritual ("End your day") | `lib/features/recover/presentation/screens/recover_screen.dart` | [x] UI built |
| 44 | `Recovery` (3) | `2219:17704` | Recover Main Screen — Soundscapes / Active mixer state | `lib/features/recover/presentation/screens/recover_screen.dart` | [x] UI built |
| 45 | `Recovery` (4) | `2219:18114` | Recover Main Screen — Readiness / Check-in & Journal state | `lib/features/recover/presentation/screens/recover_screen.dart` | [x] UI built |
| 46 | `Tutorial` (Step 1/5) | `2219:18543` | "Step 1 of 5 — Start and end each day with intention" | `lib/features/recover/presentation/screens/recovery_tutorial_screen.dart` | [x] UI built |
| 47 | `Tutorial` (Step 2/5) | `2219:18572` | "Step 2 of 5 — Breathe with the circle" | `lib/features/recover/presentation/screens/recovery_tutorial_screen.dart` | [x] UI built |
| 48 | `Tutorial` (Step 3/5) | `2219:18603` | "Step 3 of 5 — Guided & silent meditation" | `lib/features/recover/presentation/screens/recovery_tutorial_screen.dart` | [x] UI built |
| 49 | `Tutorial` (Step 4/5) | `2219:18634` | "Step 4 of 5 — Layer your soundscape" | `lib/features/recover/presentation/screens/recovery_tutorial_screen.dart` | [x] UI built |
| 50 | `Tutorial` (Step 5/5) | `2219:18665` | "Step 5 of 5 — Track what matters" | `lib/features/recover/presentation/screens/recovery_tutorial_screen.dart` | [x] UI built |
| 51 | `MedSession` (Focus Start) | `2219:18696` | Meditation Session — Focus Reset (3 min, Paused / Start) | `lib/features/recover/presentation/screens/meditation_session_screen.dart` | [x] UI built |
| 52 | `MedSession` (Focus Active) | `2219:18728` | Meditation Session — Focus Reset (Active / Breathe naturally) | `lib/features/recover/presentation/screens/meditation_session_screen.dart` | [x] UI built |
| 53 | `MedSession` (Stress Active)| `2219:18787` | Meditation Session — Anxiety Release (Active) | `lib/features/recover/presentation/screens/meditation_session_screen.dart` | [x] UI built |
| 54 | `MedSession` (Stress Start) | `2219:18755` | Meditation Session — Anxiety Release (7 min, Paused / Start) | `lib/features/recover/presentation/screens/meditation_session_screen.dart` | [x] UI built |
| 55 | `BreathSession` (Ready) | `2219:18870` | Box Breathing Session — Ready (Inhale 4 · Hold 4 · Exhale 4 · Hold 4) | `lib/features/recover/presentation/screens/breathing_session_screen.dart` | [x] UI built |
| 56 | `BreathSession` (Active) | `2219:18909` | Box Breathing Session — Active Inhale phase | `lib/features/recover/presentation/screens/breathing_session_screen.dart` | [x] UI built |
| 57 | `Container` (Sleep Log) | `2219:18814` | Sleep Log Modal ("How did you sleep?", Hours, Bedtime, Wake up, Quality) | `lib/features/recover/presentation/widgets/sleep_log_modal.dart` | [x] UI built |
| 60 | `Recovery locked` | `2219:15028` | Recover Tab — Locked state ("Buy Premium") | `lib/features/recover/presentation/screens/recover_locked_view.dart` | [x] UI built |

---

## Batch 6: Profile Tab, Sub-Screens, Subscription Paywall & Modals (Frames 63–79)

| # | Figma Frame Name | Node ID | Description | Target File / Widget | Status |
| :- | :--- | :--- | :--- | :--- | :---: |
| 63 | `Profile` | `2221:22019` | Profile Main Screen (User card, Unlock full plan banner, Settings rows, Weight/Goals, Account actions) | `lib/features/profile/presentation/screens/profile_screen.dart` | [x] UI built |
| 64 | `Assessment` (Profile Overview) | `2221:22271` | Profile Edit Overview (Ayaan Rahman, stats, weight, preferences) | `lib/features/profile/presentation/screens/profile_edit_overview_screen.dart` | [x] UI built |
| 65 | `Assessment` (Profile Edit Form)| `2221:22363` | Profile Edit Form (Full name, Email, DOB, Gender, Height, Weight) | `lib/features/profile/presentation/screens/profile_edit_form_screen.dart` | [x] UI built |
| 66 | `Assessment` (Macro Targets) | `2221:22422` | Macro Targets Screen (Protein, Fat, Carbs sliders & percentages) | `lib/features/profile/presentation/screens/macro_targets_screen.dart` | [x] UI built |
| 67 | `Assessment` (Diet Preference) | `2221:22482` | Diet Preference Screen (Balanced, Keto, Vegetarian, Vegan, etc.) | `lib/features/profile/presentation/screens/diet_preference_screen.dart` | [x] UI built |
| 68 | `Assessment` (Religion & Allergies)| `2221:22535`| Religion & Allergies Screen | `lib/features/profile/presentation/screens/religion_allergies_screen.dart` | [x] UI built |
| 69 | `Assessment` (Dislikes) | `2221:22659` | Dislikes Screen ("e.g. Eggplant, Coriander") | `lib/features/profile/presentation/screens/dislikes_screen.dart` | [x] UI built |
| 70 | `Assessment` (Medical Restrictions)| `2221:22728`| Medical Restrictions Screen (None, Diabetes, Hypertension, Celiac, etc.) | `lib/features/profile/presentation/screens/medical_restrictions_screen.dart` | [x] UI built |
| 71 | `Assessment` (Favorite Cuisines)| `2221:22776` | Favorite Cuisines Screen (None, Bengali, Italian, Japanese, etc.) | `lib/features/profile/presentation/screens/favorite_cuisines_screen.dart` | [x] UI built |
| 72 | `Assessment` (Cooking Skills) | `2221:22829` | Cooking Skills Screen (Novice, Intermediate, Advanced, Chef) | `lib/features/profile/presentation/screens/cooking_skills_screen.dart` | [x] UI built |
| 73 | `Assessment` (Goals & Milestones)| `2221:22872`| Goals, Progress & Weight Milestones Screen | `lib/features/profile/presentation/screens/profile_goals_screen.dart` | [x] UI built |
| 74 | `Assessment` (Log Weight) | `2221:22967` | Log Weight Screen ("Today · Oct 17", quick buttons, history) | `lib/features/profile/presentation/screens/log_weight_screen.dart` | [x] UI built |
| 75 | `Assessment` (Language) | `2221:23020` | Language Selection Screen (English, বাংলা, Español, Français, etc.) | `lib/features/profile/presentation/screens/language_screen.dart` | [x] UI built |
| 76 | `Assessment` (Go Premium) | `2221:23099` | Go Premium / Subscription Paywall ("Be smarter with us") | `lib/features/subscription/presentation/screens/subscription_screen.dart` | [x] UI built |
| 77 | `Assessment` (Change Password) | `2221:23227` | Change Password Screen | `lib/features/profile/presentation/screens/change_password_screen.dart` | [x] UI built |
| 78 | `Modal` (Enjoying the app?) | `2221:21978` | Rate / Feedback Modal ("Enjoying the app?") | `lib/features/profile/presentation/widgets/rate_app_modal.dart` | [x] UI built |
| 79 | `Modal` (Confirm deletion?) | `2221:22000` | Account Deletion Confirmation Modal ("Confirm deletion?") | `lib/features/profile/presentation/widgets/confirm_deletion_modal.dart` | [x] UI built |
| 80 | `Important` | `2221:23793` | Designer spacing & margin specification note | Applied globally | [x] UI built |
| 81 | `li:plus` | `2273:1848` | Plus icon component instance | Built-in icon | [x] UI built |
| 82 | `Container` | `2288:2402` | Stepper control (`- 3 +`) helper component | Built-in widget | [x] UI built |
