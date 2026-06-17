import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_asset_image.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../providers/onboarding_provider.dart';

class OnboardingAssessmentScreen extends ConsumerStatefulWidget {
  const OnboardingAssessmentScreen({super.key});

  @override
  ConsumerState<OnboardingAssessmentScreen> createState() =>
      _OnboardingAssessmentScreenState();
}

class _OnboardingAssessmentScreenState
    extends ConsumerState<OnboardingAssessmentScreen> {
  int _currentStep = 1;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (_currentStep > 1) {
              setState(() => _currentStep--);
            } else {
              context.go('/welcome');
            }
          },
        ),
        title: Text(
          'Assessment Tubuh',
          style: AppTextStyles.h3.copyWith(color: AppColors.primary),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Progress indicator ──
            _buildProgressBar(),

            Expanded(
              child: SingleChildScrollView(
                padding: AppSpacing.pageWithVertical,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildStepContent(state, notifier),
                ),
              ),
            ),

            // ── Bottom navigation / CTA bar ──
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AppButton.primary(
                text: _currentStep == 4 ? 'Mulai Analisis' : 'Lanjutkan →',
                onPressed: () {
                  if (_currentStep < 4) {
                    setState(() => _currentStep++);
                  } else {
                    context.go('/loading');
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    final progress = _currentStep / 4.0;
    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          minHeight: 6,
          backgroundColor: AppColors.border,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.lime),
        ),
        const SizedBox(height: AppSpacing.xs),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Langkah $_currentStep dari 4',
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}% selesai',
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.limeDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStepContent(OnboardingState state, OnboardingNotifier notifier) {
    switch (_currentStep) {
      case 1:
        return _buildStepGenderAge(state, notifier);
      case 2:
        return _buildStepHeightWeight(state, notifier);
      case 3:
        return _buildStepActivity(state, notifier);
      case 4:
        return _buildStepSomatotype(state, notifier);
      default:
        return const SizedBox.shrink();
    }
  }

  // ══════════════════════════════════════════════
  // STEP 1: GENDER & AGE
  // ══════════════════════════════════════════════

  Widget _buildStepGenderAge(OnboardingState state, OnboardingNotifier notifier) {
    return Column(
      key: const ValueKey('step1'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Pilih Jenis Kelamin & Umur', style: AppTextStyles.h2),
        const SizedBox(height: 8),
        Text(
          'Informasi ini digunakan untuk menghitung metabolisme basal (BMR) Anda.',
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: AppSpacing.xl),

        // Gender row
        Row(
          children: [
            Expanded(
              child: _buildGenderCard(
                gender: Gender.male,
                title: 'Laki-laki',
                icon: Icons.male_rounded,
                isSelected: state.gender == Gender.male,
                onTap: () => notifier.updateGender(Gender.male),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _buildGenderCard(
                gender: Gender.female,
                title: 'Perempuan',
                icon: Icons.female_rounded,
                isSelected: state.gender == Gender.female,
                onTap: () => notifier.updateGender(Gender.female),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),

        // Age section
        Text('Umur Anda', style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline_rounded,
                    size: 32, color: AppColors.primary),
                onPressed: () {
                  if (state.age > 1) notifier.updateAge(state.age - 1);
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '${state.age}',
                    style: AppTextStyles.statLarge.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text('tahun', style: AppTextStyles.bodySmall),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline_rounded,
                    size: 32, color: AppColors.primary),
                onPressed: () {
                  if (state.age < 120) notifier.updateAge(state.age + 1);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGenderCard({
    required Gender gender,
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.limeLight : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 48,
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════
  // STEP 2: HEIGHT & WEIGHT
  // ══════════════════════════════════════════════

  Widget _buildStepHeightWeight(
      OnboardingState state, OnboardingNotifier notifier) {
    return Column(
      key: const ValueKey('step2'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tinggi & Berat Badan', style: AppTextStyles.h2),
        const SizedBox(height: 8),
        Text(
          'Gunakan slider atau tombol untuk menyesuaikan data tubuh Anda secara presisi.',
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: AppSpacing.xl),

        // Height card
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Tinggi Badan', style: AppTextStyles.label),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${state.height.toInt()}',
                        style: AppTextStyles.statMedium.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Text('cm', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, color: AppColors.textSecondary),
                    onPressed: () {
                      if (state.height > 120) {
                        notifier.updateHeight(state.height - 1);
                      }
                    },
                  ),
                  Expanded(
                    child: Slider(
                      value: state.height,
                      min: 120,
                      max: 220,
                      activeColor: AppColors.lime,
                      inactiveColor: AppColors.border,
                      onChanged: (val) => notifier.updateHeight(val.roundToDouble()),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: AppColors.textSecondary),
                    onPressed: () {
                      if (state.height < 220) {
                        notifier.updateHeight(state.height + 1);
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Weight card
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Berat Badan', style: AppTextStyles.label),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${state.weight.toInt()}',
                        style: AppTextStyles.statMedium.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Text('kg', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, color: AppColors.textSecondary),
                    onPressed: () {
                      if (state.weight > 30) {
                        notifier.updateWeight(state.weight - 1);
                      }
                    },
                  ),
                  Expanded(
                    child: Slider(
                      value: state.weight,
                      min: 30,
                      max: 180,
                      activeColor: AppColors.lime,
                      inactiveColor: AppColors.border,
                      onChanged: (val) => notifier.updateWeight(val.roundToDouble()),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: AppColors.textSecondary),
                    onPressed: () {
                      if (state.weight < 180) {
                        notifier.updateWeight(state.weight + 1);
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════
  // STEP 3: ACTIVITY LEVEL
  // ══════════════════════════════════════════════

  Widget _buildStepActivity(OnboardingState state, OnboardingNotifier notifier) {
    final activities = [
      _ActivityOption(
        level: ActivityLevel.sedentary,
        title: 'Sedentary (Sangat Jarang)',
        desc: 'Bekerja kantoran, minim olahraga atau aktivitas fisik.',
        icon: Icons.desk_rounded,
      ),
      _ActivityOption(
        level: ActivityLevel.lightlyActive,
        title: 'Lightly Active (Jarang)',
        desc: 'Olahraga ringan 1-3 kali/minggu, atau banyak berjalan.',
        icon: Icons.directions_walk_rounded,
      ),
      _ActivityOption(
        level: ActivityLevel.moderatelyActive,
        title: 'Moderately Active (Cukup Aktif)',
        desc: 'Olahraga intensitas sedang 3-5 kali/minggu.',
        icon: Icons.directions_run_rounded,
      ),
      _ActivityOption(
        level: ActivityLevel.veryActive,
        title: 'Very Active (Sangat Aktif)',
        desc: 'Olahraga berat 6-7 kali/minggu.',
        icon: Icons.fitness_center_rounded,
      ),
      _ActivityOption(
        level: ActivityLevel.extraActive,
        title: 'Extra Active (Atletis)',
        desc: 'Olahraga 2x sehari, latihan fisik berat, atau pekerjaan fisik.',
        icon: Icons.bolt_rounded,
      ),
    ];

    return Column(
      key: const ValueKey('step3'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tingkat Aktivitas Harian', style: AppTextStyles.h2),
        const SizedBox(height: 8),
        Text(
          'Hal ini penting untuk menentukan TDEE (Total pengeluaran energi harian) Anda.',
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: AppSpacing.xl),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: activities.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final option = activities[index];
            final isSelected = state.activityLevel == option.level;
            return AppCard(
              color: isSelected ? AppColors.limeLight : AppColors.surface,
              onTap: () => notifier.updateActivityLevel(option.level),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withValues(alpha: 0.15)
                          : AppColors.background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      option.icon,
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          option.title,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          option.desc,
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  if (isSelected)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════
  // STEP 4: SOMATOTYPE
  // ══════════════════════════════════════════════

  Widget _buildStepSomatotype(
      OnboardingState state, OnboardingNotifier notifier) {
    final types = [
      _SomatotypeOption(
        type: Somatotype.ectomorph,
        title: 'Ectomorph',
        desc: 'Cenderung ramping, metabolisme sangat cepat, sulit menaikkan berat badan/otot.',
        hint: 'Karakteristik: Bahu & pinggul sempit.',
      ),
      _SomatotypeOption(
        type: Somatotype.mesomorph,
        title: 'Mesomorph',
        desc: 'Proporsi tubuh atletis alami, metabolisme seimbang, mudah membentuk otot/membakar lemak.',
        hint: 'Karakteristik: Bahu lebar, pinggul ramping.',
      ),
      _SomatotypeOption(
        type: Somatotype.endomorph,
        title: 'Endomorph',
        desc: 'Cenderung menyimpan lemak, metabolisme lebih lambat, mudah menaikkan berat badan.',
        hint: 'Karakteristik: Rangka tubuh lebar & bulat.',
      ),
    ];

    return Column(
      key: const ValueKey('step4'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tipe Genetik / Somatotype', style: AppTextStyles.h2),
        const SizedBox(height: 8),
        Text(
          'Pilih tipe tubuh yang paling menggambarkan kondisi genetik/kerangka fisik Anda.',
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: AppSpacing.xl),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: types.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final option = types[index];
            final isSelected = state.somatotype == option.type;
            
            final String imagePath;
            switch (option.type) {
              case Somatotype.ectomorph:
                imagePath = AppAssets.ectomorph;
                break;
              case Somatotype.mesomorph:
                imagePath = AppAssets.mesomorph;
                break;
              case Somatotype.endomorph:
                imagePath = AppAssets.endomorph;
                break;
            }

            return AppCard(
              color: isSelected ? AppColors.limeLight : AppColors.surface,
              border: isSelected
                  ? Border.all(color: AppColors.primary, width: 2)
                  : Border.all(color: AppColors.border, width: 1),
              onTap: () => notifier.updateSomatotype(option.type),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: AppAssetImage(
                      assetPath: imagePath,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              option.title,
                              style: AppTextStyles.h3.copyWith(
                                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: AppColors.primary,
                                size: 20,
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          option.desc,
                          style: AppTextStyles.bodySmall.copyWith(
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          option.hint,
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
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
    );
  }
}

// ── Helper classes ──

class _ActivityOption {
  final ActivityLevel level;
  final String title;
  final String desc;
  final IconData icon;

  const _ActivityOption({
    required this.level,
    required this.title,
    required this.desc,
    required this.icon,
  });
}

class _SomatotypeOption {
  final Somatotype type;
  final String title;
  final String desc;
  final String hint;

  const _SomatotypeOption({
    required this.type,
    required this.title,
    required this.desc,
    required this.hint,
  });
}
