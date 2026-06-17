import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_section_header.dart';
import '../onboarding/providers/onboarding_provider.dart';
import '../nutrition/presentation/providers/nutrition_provider.dart';
import '../nutrition/screens/nutrition_screen.dart';
import '../training/screens/training_screen.dart';
import '../migo/screens/migo_screen.dart';
import '../profile/screens/profile_screen.dart';
import '../migo/presentation/providers/migo_provider.dart';
import 'presentation/widgets/dashboard_header.dart';
import 'presentation/widgets/calorie_summary_card.dart';
import 'presentation/widgets/macro_summary_card.dart';
import 'presentation/widgets/migo_status_card.dart';
import 'presentation/widgets/quick_actions_grid.dart';

import 'presentation/providers/dashboard_tab_provider.dart';

/// Main dashboard with bottom navigation (5 tabs).
/// Home tab displays dynamic calorie calculation based on onboarding provider & goal.
class MainDashboardScreen extends ConsumerWidget {
  const MainDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(dashboardTabProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: currentTab,
        children: const [
          _HomeTab(),
          NutritionScreen(),
          TrainingScreen(),
          MigoScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: SafeArea(
          child: BottomNavigationBar(
            currentIndex: currentTab,
            onTap: (index) => ref.read(dashboardTabProvider.notifier).state = index,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.restaurant_menu_rounded),
                label: 'Nutrition',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.fitness_center_rounded),
                label: 'Training',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.pets_rounded),
                label: 'Migo',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════
// HOME TAB
// ══════════════════════════════════════════════

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                _HomeDashboardHeader(),
                SizedBox(height: 24),
                _HomeCalorieSummaryCard(),
                SizedBox(height: 16),
                _HomeMacroSummaryCard(),
                SizedBox(height: 16),
                _HomeMigoStatusCard(),
                SizedBox(height: 24),
                AppSectionHeader(title: 'Aksi Cepat'),
                SizedBox(height: 16),
                _HomeQuickActionsGrid(),
                SizedBox(height: 24),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeDashboardHeader extends ConsumerWidget {
  const _HomeDashboardHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(onboardingProvider.select((s) => s.userName));
    final goal = ref.watch(onboardingProvider.select((s) => s.goal));
    final challengeDay = ref.watch(onboardingProvider.select((s) => s.challengeDay));
    final streak = ref.watch(onboardingProvider.select((s) => s.currentStreak));

    return DashboardHeader(
      userName: userName,
      goal: goal,
      challengeDay: challengeDay,
      streak: streak,
      onProfileTap: () => ref.read(dashboardTabProvider.notifier).state = 4,
    );
  }
}

class _HomeCalorieSummaryCard extends ConsumerWidget {
  const _HomeCalorieSummaryCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetCalorie = ref.watch(onboardingProvider.select((s) => s.adjustedCalorieTarget));
    final consumedCalorie = ref.watch(nutritionProvider.select((s) => s.consumedCalories));
    final burnedCalorie = ref.watch(nutritionProvider.select((s) => s.burnedCalories));

    return CalorieSummaryCard(
      targetCalorie: targetCalorie,
      consumedCalorie: consumedCalorie,
      burnedCalorie: burnedCalorie,
    );
  }
}

class _HomeMacroSummaryCard extends ConsumerWidget {
  const _HomeMacroSummaryCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetCalorie = ref.watch(onboardingProvider.select((s) => s.adjustedCalorieTarget));
    final weight = ref.watch(onboardingProvider.select((s) => s.weight));

    final proteinCurrent = ref.watch(nutritionProvider.select((s) => s.totalProtein));
    final carbsCurrent = ref.watch(nutritionProvider.select((s) => s.totalCarbs));
    final fatCurrent = ref.watch(nutritionProvider.select((s) => s.totalFat));

    final double proteinTarget = weight > 0 ? weight * 2.0 : 120.0;
    final double fatTarget = (targetCalorie * 0.25) / 9.0;
    final double carbsTarget = (targetCalorie - (proteinTarget * 4.0) - (fatTarget * 9.0)) / 4.0;

    return MacroSummaryCard(
      proteinCurrent: proteinCurrent,
      proteinTarget: proteinTarget,
      carbsCurrent: carbsCurrent,
      carbsTarget: carbsTarget,
      fatCurrent: fatCurrent,
      fatTarget: fatTarget,
    );
  }
}

class _HomeMigoStatusCard extends ConsumerWidget {
  const _HomeMigoStatusCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final level = ref.watch(migoProvider.select((s) => s.level));
    final xp = ref.watch(migoProvider.select((s) => s.xp));
    final mood = ref.watch(migoProvider.select((s) => s.mood));

    return MigoStatusCard(
      level: level,
      xp: xp,
      mood: mood,
    );
  }
}

class _HomeQuickActionsGrid extends ConsumerWidget {
  const _HomeQuickActionsGrid();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return QuickActionsGrid(
      onLogMakanTap: () => ref.read(dashboardTabProvider.notifier).state = 1,
      onLogOlahragaTap: () => ref.read(dashboardTabProvider.notifier).state = 2,
    );
  }
}
