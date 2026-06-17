import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_asset_image.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_stat_card.dart';
import '../onboarding/providers/onboarding_provider.dart';

/// Body analysis result screen based on Stitch design, integrated with Riverpod state.
class BodyAnalysisResultScreen extends ConsumerWidget {
  const BodyAnalysisResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);

    // Dynamic messaging and styling based on BMI category
    final String bmiLabel = state.bmiCategoryIndonesian;
    final double bmiVal = state.bmi;
    Color bmiColor = AppColors.lime;
    String bmiDescription = '';
    String bodyTypeAsset = AppAssets.migoProcessing;

    if (bmiVal < 18.5) {
      bmiColor = AppColors.info;
      bmiDescription = 'Tubuhmu membutuhkan asupan nutrisi tambahan untuk mencapai kondisi ideal. Yuk mulai atur pola makan sehat!';
      bodyTypeAsset = AppAssets.ectomorph;
    } else if (bmiVal < 25.0) {
      bmiColor = AppColors.success;
      bmiDescription = 'Kondisi tubuhmu berada di tingkat yang optimal dan sangat baik! Pertahankan pola hidup ini untuk jangka panjang.';
      bodyTypeAsset = AppAssets.mesomorph;
    } else if (bmiVal < 30.0) {
      bmiColor = AppColors.warning;
      bmiDescription = 'Sedikit penyesuaian kalori harian dan olahraga teratur akan membantumu kembali ke berat badan ideal secara sehat.';
      bodyTypeAsset = AppAssets.endomorph;
    } else {
      bmiColor = AppColors.error;
      bmiDescription = 'Yuk fokus menjaga kesehatan! GiziGo akan merekomendasikan defisit kalori dan olahraga yang ramah untuk sendi dan jantung.';
      bodyTypeAsset = AppAssets.endomorph;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/onboarding'),
        ),
        title: Text(
          'GiziGo',
          style: AppTextStyles.displayLarge.copyWith(fontSize: 22),
        ),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.page,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.xs),

            // ── Title ──
            Text('Hasil Analisis', style: AppTextStyles.h1),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'Berdasarkan data tubuh yang kamu input',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Illustration card with BMI badge ──
            Stack(
              children: [
                AppCard(
                  padding: EdgeInsets.zero,
                  gradient: AppColors.softGreenGradient,
                  child: SizedBox(
                    width: double.infinity,
                    height: 240,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Dynamic Illustration based on BMI
                          Container(
                            width: 120,
                            height: 140,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: AppAssetImage(
                              assetPath: bodyTypeAsset,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              bmiDescription,
                              style: AppTextStyles.caption.copyWith(
                                color: AppColors.primaryDark,
                                height: 1.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // BMI Badge
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.round),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: bmiColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'BMI: ${bmiVal.toStringAsFixed(1)} ($bmiLabel)',
                          style: AppTextStyles.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Target kalori harian card (defaults to TDEE) ──
            AppCard(
              child: Row(
                children: [
                  // Left accent bar
                  Container(
                    width: 4,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.lime,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ESTIMASI KEBUTUHAN ENERGI (TDEE)',
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              state.tdee.toStringAsFixed(0),
                              style: AppTextStyles.statLarge,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'kcal/hari',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.limeLight,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: const Icon(
                      Icons.track_changes_rounded,
                      color: AppColors.lime,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // ── BMR & TDEE cards ──
            Row(
              children: [
                Expanded(
                  child: AppStatCard(
                    icon: Icons.monitor_heart_outlined,
                    label: 'BMR',
                    value: state.bmr.toStringAsFixed(0),
                    subtitle: 'Kebutuhan Rehat (kcal)',
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppStatCard(
                    icon: Icons.directions_run_rounded,
                    label: 'TDEE',
                    value: state.tdee.toStringAsFixed(0),
                    subtitle: 'Kebutuhan Aktif (kcal)',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            // ── CTA Button ──
            AppButton.primary(
              text: 'Lanjutkan ke Target Goal',
              icon: Icons.arrow_forward_rounded,
              onPressed: () => context.go('/goal-selection'),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}
