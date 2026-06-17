import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_assets.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../onboarding/providers/onboarding_provider.dart';
import '../analysis/domain/goal_recommendation_service.dart';
import '../../core/services/local_storage_service.dart';

class GoalSelectionScreen extends ConsumerStatefulWidget {
  const GoalSelectionScreen({super.key});

  @override
  ConsumerState<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends ConsumerState<GoalSelectionScreen> {
  FitnessGoal _selectedGoal = FitnessGoal.maintain;
  bool _fromProfile = false;

  @override
  void initState() {
    super.initState();
    // Pre-populate selection with recommended goal
    final state = ref.read(onboardingProvider);
    final recommendation = GoalRecommendationService.calculate(
      bmi: state.bmi,
      activityLevel: state.activityLevel,
      somatotype: state.somatotype,
    );
    _selectedGoal = recommendation.recommendedGoal;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Check if we came from Profile
    final extra = GoRouterState.of(context).extra;
    if (extra is Map<String, dynamic> && extra['fromProfile'] == true) {
      _fromProfile = true;
      // Pre-select the current goal instead of recommendation when editing
      _selectedGoal = ref.read(onboardingProvider).goal;
    }
  }

  String _getGoalLabel(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.bulking:
        return 'Bulking';
      case FitnessGoal.cutting:
        return 'Cutting';
      case FitnessGoal.maintain:
        return 'Maintain';
      case FitnessGoal.leanBody:
        return 'Lean Body';
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);

    // Compute recommendation from metrics
    final recommendation = GoalRecommendationService.calculate(
      bmi: state.bmi,
      activityLevel: state.activityLevel,
      somatotype: state.somatotype,
    );

    final goals = [
      _GoalOption(
        goal: FitnessGoal.maintain,
        title: 'Maintain (Pertahankan BB)',
        desc: 'Menjaga berat badan ideal, meningkatkan kesehatan & energi harian.',
        impact: 'Kebutuhan kalori harian sama dengan TDEE.',
        calorieDiffText: '±0 kcal',
        color: AppColors.primary,
        icon: Icons.favorite_rounded,
      ),
      _GoalOption(
        goal: FitnessGoal.cutting,
        title: 'Cutting (Turunkan BB)',
        desc: 'Fokus menurunkan lemak tubuh secara bertahap dan aman.',
        impact: 'Defisit 500 kcal di bawah TDEE harian Anda.',
        calorieDiffText: '-500 kcal',
        color: AppColors.error,
        icon: Icons.trending_down_rounded,
      ),
      _GoalOption(
        goal: FitnessGoal.bulking,
        title: 'Bulking (Naikkan BB)',
        desc: 'Fokus menaikkan berat badan dan membentuk massa otot.',
        impact: 'Surplus 500 kcal di atas TDEE harian Anda.',
        calorieDiffText: '+500 kcal',
        color: AppColors.success,
        icon: Icons.trending_up_rounded,
      ),
      _GoalOption(
        goal: FitnessGoal.leanBody,
        title: 'Lean Body (Tubuh Atletis)',
        desc: 'Membentuk massa otot rendah lemak (rekomposisi tubuh).',
        impact: 'Defisit ringan 200 kcal di bawah TDEE harian Anda.',
        calorieDiffText: '-200 kcal',
        color: AppColors.info,
        icon: Icons.fitness_center_rounded,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Pilih Goal Anda',
          style: AppTextStyles.h3.copyWith(color: AppColors.primary),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: AppSpacing.pageWithVertical,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Apa target utama Anda?',
                      style: AppTextStyles.h1,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'GiziGo akan menyesuaikan target kalori harian dan panduan olahraga berdasarkan target yang Anda pilih.',
                      style: AppTextStyles.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // ── Rekomendasi Migo Card ──
                    AppCard(
                      color: AppColors.limeLight,
                      border: Border.all(color: AppColors.lime, width: 1.5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF8D8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Image.asset(
                                AppAssets.migoThinking,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 8,
                                  runSpacing: 4,
                                  children: [
                                    Text(
                                      'Rekomendasi Migo',
                                      style: AppTextStyles.caption.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.primary,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        'Rekomendasi',
                                        style: AppTextStyles.caption.copyWith(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Disarankan: ${_getGoalLabel(recommendation.recommendedGoal)}',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  recommendation.reason,
                                  style: AppTextStyles.bodySmall.copyWith(
                                    height: 1.4,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.bolt_rounded,
                                      color: AppColors.limeDark,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        'Penyesuaian: ${recommendation.calorieAdjustmentLabel}',
                                        style: AppTextStyles.caption.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (recommendation.isMedicalDisclaimerRequired) ...[
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: AppColors.error.withValues(alpha: 0.05),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: AppColors.error.withValues(alpha: 0.15),
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Icon(
                                          Icons.warning_amber_rounded,
                                          color: AppColors.error,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            recommendation.disclaimer,
                                            style: AppTextStyles.caption.copyWith(
                                              color: AppColors.error,
                                              fontSize: 10,
                                              height: 1.3,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: goals.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final option = goals[index];
                        final cleanTitle = option.title.replaceAll(' (Pertahankan BB)', '')
                                                      .replaceAll(' (Turunkan BB)', '')
                                                      .replaceAll(' (Naikkan BB)', '')
                                                      .replaceAll(' (Tubuh Atletis)', '');
                        final isSelected = _selectedGoal == option.goal;
                        final isRecommended = option.goal == recommendation.recommendedGoal;

                        return AppCard(
                          color: isSelected ? AppColors.limeLight : AppColors.surface,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : (isRecommended ? AppColors.lime : AppColors.border),
                            width: isSelected ? 2 : (isRecommended ? 1.5 : 1),
                          ),
                          onTap: () {
                            setState(() => _selectedGoal = option.goal);
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary.withValues(alpha: 0.15)
                                      : AppColors.background,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  option.icon,
                                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (isRecommended) ...[
                                      Container(
                                        margin: const EdgeInsets.only(bottom: 6),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.lime,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          'DIREKOMENDASIKAN MIGO',
                                          style: AppTextStyles.caption.copyWith(
                                            color: Colors.white,
                                            fontSize: 8,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          cleanTitle,
                                          style: AppTextStyles.bodyMedium.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: isSelected
                                                ? AppColors.primary
                                                : AppColors.textPrimary,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? AppColors.primary.withValues(alpha: 0.1)
                                                : AppColors.border,
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            option.calorieDiffText,
                                            style: AppTextStyles.caption.copyWith(
                                              color: isSelected ? AppColors.primary : AppColors.textSecondary,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      option.desc,
                                      style: AppTextStyles.bodySmall,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      option.impact,
                                      style: AppTextStyles.caption.copyWith(
                                        color: AppColors.textSecondary,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AppButton.primary(
                text: _fromProfile ? 'Simpan Perubahan' : 'Mulai Program Sekarang',
                icon: _fromProfile ? Icons.check_rounded : Icons.arrow_forward_rounded,
                onPressed: () {
                  // Save goal to provider
                  notifier.updateGoal(_selectedGoal);

                  if (_fromProfile) {
                    // Coming from Profile: just update and pop back
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Target program berhasil diperbarui!'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    context.pop();
                  } else {
                    // Normal onboarding flow
                    LocalStorageService.saveOnboardingCompleted(true);
                    LocalStorageService.saveGoalSelected(true);

                    if (LocalStorageService.isLoggedIn()) {
                      context.go('/home');
                    } else {
                      context.go('/login');
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalOption {
  final FitnessGoal goal;
  final String title;
  final String desc;
  final String impact;
  final String calorieDiffText;
  final Color color;
  final IconData icon;

  const _GoalOption({
    required this.goal,
    required this.title,
    required this.desc,
    required this.impact,
    required this.calorieDiffText,
    required this.color,
    required this.icon,
  });
}
