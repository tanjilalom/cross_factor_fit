import '../widgets/figma_bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/auth/presentation/screens/verify_email_screen.dart';
import '../../features/fuel/presentation/screens/food_scanner_screen.dart';
import '../../features/fuel/presentation/screens/fuel_screen.dart';
import '../../features/fuel/presentation/screens/recipe_detail_screen.dart';
import '../../features/fuel/presentation/screens/search_food_screen.dart';
import '../../features/fuel/presentation/screens/update_diet_plan_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/questionnaire_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/profile/presentation/screens/cooking_skills_screen.dart';
import '../../features/profile/presentation/screens/diet_preference_screen.dart';
import '../../features/profile/presentation/screens/dislikes_screen.dart';
import '../../features/profile/presentation/screens/favorite_cuisines_screen.dart';
import '../../features/profile/presentation/screens/language_screen.dart';
import '../../features/profile/presentation/screens/log_weight_screen.dart';
import '../../features/profile/presentation/screens/macro_targets_screen.dart';
import '../../features/profile/presentation/screens/medical_restrictions_screen.dart';
import '../../features/profile/presentation/screens/profile_edit_form_screen.dart';
import '../../features/profile/presentation/screens/profile_edit_overview_screen.dart';
import '../../features/profile/presentation/screens/profile_goals_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/religion_allergies_screen.dart';
import '../../features/recover/presentation/screens/breathing_session_screen.dart';
import '../../features/recover/presentation/screens/meditation_session_screen.dart';
import '../../features/recover/presentation/screens/recover_screen.dart';
import '../../features/recover/presentation/screens/recovery_tutorial_screen.dart';
import '../../features/subscription/presentation/screens/subscription_screen.dart';
import '../../features/train/presentation/screens/active_coach_screen.dart';
import '../../features/train/presentation/screens/ai_coach_setup_screen.dart';
import '../../features/train/presentation/screens/train_screen.dart';
import '../../features/train/presentation/screens/train_locked_view.dart';
import '../../features/train/presentation/screens/workout_detail_screen.dart';
import '../../features/train/presentation/screens/workout_setup_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'rootNav');

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      // 5 Persistent Tabs matching Figma order: Home (0), Fuel (1), Train (2), Recover (3), Profile (4)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNestedNavigation(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/fuel',
                builder: (context, state) => const FuelScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/train',
                builder: (context, state) => const TrainScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/recover',
                builder: (context, state) => const RecoverScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Splash, Onboarding, Auth & Initial Questionnaire
      GoRoute(
        path: '/splash',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/signup',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/login',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: '/verify-email',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final email = state.extra as String? ?? 'yoy@gmail.com';
          return VerifyEmailScreen(email: email);
        },
      ),
      GoRoute(
        path: '/questionnaire',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const QuestionnaireScreen(),
      ),

      // Notifications & Subscription
      GoRoute(
        path: '/subscription',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SubscriptionScreen(),
      ),
      GoRoute(
        path: '/notifications',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NotificationsScreen(),
      ),

      // Train Sub-routes (Batch 3)
      GoRoute(
        path: '/train/locked',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const TrainLockedView(),
      ),
      GoRoute(
        path: '/train/ai-coach-setup',
        redirect: (context, state) => '/train/ai-setup',
      ),
      GoRoute(
        path: '/train/ai-setup',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AiCoachSetupScreen(),
      ),
      GoRoute(
        path: '/train/detail',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const WorkoutDetailScreen(),
      ),
      GoRoute(
        path: '/train/setup',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const WorkoutSetupScreen(),
      ),
      GoRoute(
        path: '/train/active-coach',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => ActiveCoachScreen(
          initialPhase:
              (int.tryParse(state.uri.queryParameters['phase'] ?? '') ?? 0)
                  .clamp(0, 8),
        ),
      ),

      // Fuel Sub-routes (Batch 4)
      GoRoute(
        path: '/fuel/update-diet',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const UpdateDietPlanScreen(),
      ),
      GoRoute(
        path: '/fuel/recipe',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RecipeDetailScreen(),
      ),
      GoRoute(
        path: '/fuel/search',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SearchFoodScreen(),
      ),
      GoRoute(
        path: '/fuel/scanner',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const FoodScannerScreen(),
      ),

      // Recover Sub-routes (Batch 5)
      GoRoute(
        path: '/recover/tutorial',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RecoveryTutorialScreen(),
      ),
      GoRoute(
        path: '/recover/meditation',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final category = state.uri.queryParameters['category'] ?? 'Focus';
          final title = state.uri.queryParameters['title'] ?? 'Focus Reset';
          final minutes =
              int.tryParse(state.uri.queryParameters['minutes'] ?? '3') ?? 3;
          return MeditationSessionScreen(
            category: category,
            title: title,
            initialMinutes: minutes,
          );
        },
      ),
      GoRoute(
        path: '/recover/breathing',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const BreathingSessionScreen(),
      ),

      // Profile Sub-routes (Batch 6)
      GoRoute(
        path: '/profile/edit',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ProfileEditOverviewScreen(),
      ),
      GoRoute(
        path: '/profile/edit-form',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ProfileEditFormScreen(),
      ),
      GoRoute(
        path: '/profile/macro-targets',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MacroTargetsScreen(),
      ),
      GoRoute(
        path: '/profile/diet-preference',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const DietPreferenceScreen(),
      ),
      GoRoute(
        path: '/profile/religion-allergies',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ReligionAllergiesScreen(),
      ),
      GoRoute(
        path: '/profile/dislikes',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const DislikesScreen(),
      ),
      GoRoute(
        path: '/profile/medical-restrictions',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MedicalRestrictionsScreen(),
      ),
      GoRoute(
        path: '/profile/favorite-cuisines',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const FavoriteCuisinesScreen(),
      ),
      GoRoute(
        path: '/profile/cooking-skills',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CookingSkillsScreen(),
      ),
      GoRoute(
        path: '/profile/goals',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ProfileGoalsScreen(),
      ),
      GoRoute(
        path: '/profile/log-weight',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LogWeightScreen(),
      ),
      GoRoute(
        path: '/profile/language',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: '/profile/change-password',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ChangePasswordScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class ScaffoldWithNestedNavigation extends StatelessWidget {
  const ScaffoldWithNestedNavigation(
      {super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.black,
        extendBody: true,
        body: navigationShell,
        bottomNavigationBar: FigmaBottomNavigation(
          selectedIndex: navigationShell.currentIndex,
          onSelect: (index) => navigationShell.goBranch(index,
              initialLocation: index == navigationShell.currentIndex),
        ),
      );
}
