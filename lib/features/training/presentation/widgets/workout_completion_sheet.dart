import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_asset_image.dart';
import '../../../../core/constants/app_assets.dart';
import 'package:google_fonts/google_fonts.dart';

class WorkoutCompletionSheet extends StatelessWidget {
  final double caloriesBurned;
  final int xpReward;
  final String? badgeName;
  final VoidCallback onDismiss;

  const WorkoutCompletionSheet({
    super.key,
    required this.caloriesBurned,
    required this.xpReward,
    this.badgeName,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Soft lime circle with mascot (112x112, contain, no cropping)
            Container(
              width: 112,
              height: 112,
              decoration: const BoxDecoration(
                color: AppColors.limeLight,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(16),
              child: const AppAssetImage(
                assetPath: AppAssets.migoTiredButProud,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 24),

            // Congratulations Title
            Text(
              'Latihan Selesai!',
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'Kamu membakar sekitar ${caloriesBurned.toInt()} kcal.',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'Migo bangga sama prosesmu. Tetap semangat!',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // XP and badge container
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.limeLight,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: AppColors.lime, width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.limeDark, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        '+$xpReward XP untuk Migo',
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
                if (badgeName != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.2), width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.workspace_premium_rounded, color: AppColors.primary, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          'Badge: $badgeName',
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 28),

            // Done CTA
            AppButton.primary(
              text: 'Keren!',
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}
