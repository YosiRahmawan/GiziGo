import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_theme.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/onboarding/screens/onboarding_assessment_screen.dart';
import '../features/onboarding/screens/loading_screen.dart';
import '../features/analysis/body_analysis_result_screen.dart';
import '../features/auth/login_register_screen.dart';
import '../features/auth/goal_selection_screen.dart';
import '../features/dashboard/main_dashboard_screen.dart';
import '../features/nutrition/presentation/screens/add_food_screen.dart';
import '../features/nutrition/presentation/screens/calorie_calculator_screen.dart';
import '../features/nutrition/presentation/providers/nutrition_provider.dart';
import '../features/training/presentation/screens/create_workout_schedule_screen.dart';
import '../features/training/presentation/screens/workout_session_screen.dart';
import '../features/training/domain/models/workout_plan.dart';
import '../features/migo/domain/models/boss_challenge.dart';
import '../features/profile/screens/edit_profile_screen.dart';

/// GiziGo app root — MaterialApp.router with GoRouter wrapped in Riverpod ProviderScope.
class GiziGoApp extends StatelessWidget {
  const GiziGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProviderScope(
      child: _GiziGoAppMaterial(),
    );
  }
}

class _GiziGoAppMaterial extends StatelessWidget {
  const _GiziGoAppMaterial();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GiziGo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: _router,
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingAssessmentScreen(),
    ),
    GoRoute(
      path: '/loading',
      builder: (context, state) => const OnboardingLoadingScreen(),
    ),
    GoRoute(
      path: '/analysis-result',
      builder: (context, state) => const BodyAnalysisResultScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginRegisterScreen(),
    ),
    GoRoute(
      path: '/goal-selection',
      builder: (context, state) => const GoalSelectionScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const MainDashboardScreen(),
    ),
    GoRoute(
      path: '/nutrition/add-food',
      builder: (context, state) {
        final Map<String, dynamic>? extra = state.extra as Map<String, dynamic>?;
        final MealType? initialMealType = extra?['mealType'] as MealType?;
        final double? prefilledCalories = extra?['prefilledCalories'] as double?;
        final String? prefilledFoodName = extra?['prefilledFoodName'] as String?;
        return AddFoodScreen(
          initialMealType: initialMealType,
          prefilledCalories: prefilledCalories,
          prefilledFoodName: prefilledFoodName,
        );
      },
    ),
    GoRoute(
      path: '/nutrition/calorie-calculator',
      builder: (context, state) => const CalorieCalculatorScreen(),
    ),
    GoRoute(
      path: '/training/create-schedule',
      builder: (context, state) => const CreateWorkoutScheduleScreen(),
    ),
    GoRoute(
      path: '/training/session',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        final plan = extra['workoutPlan'] as WorkoutPlan;
        final boss = extra['bossChallenge'] as BossChallenge?;
        return WorkoutSessionScreen(workoutPlan: plan, bossChallenge: boss);
      },
    ),
    GoRoute(
      path: '/profile/edit',
      builder: (context, state) => const EditProfileScreen(),
    ),
  ],
);
