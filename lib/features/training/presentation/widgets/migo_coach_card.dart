import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_asset_image.dart';
import '../../../../core/constants/app_assets.dart';
import '../../domain/models/workout_difficulty.dart';

class MigoCoachCard extends StatelessWidget {
  final String coachInsight;
  final String workoutType;
  final WorkoutDifficulty difficulty;
  final int sessionsPerWeek;
  final String weeklyFocus;

  const MigoCoachCard({
    super.key,
    required this.coachInsight,
    required this.workoutType,
    required this.difficulty,
    required this.sessionsPerWeek,
    required this.weeklyFocus,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      gradient: AppColors.softGreenGradient,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row: Migo Avatar + Card Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(8),
                child: const AppAssetImage(
                  assetPath: AppAssets.migoThinking,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'MIGO COACH',
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Rekomendasi Migo',
                      style: AppTextStyles.h2.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Divider
          Container(
            height: 1,
            color: AppColors.primary.withValues(alpha: 0.15),
          ),
          const SizedBox(height: 16),

          // Dynamic coach insight text
          Text(
            coachInsight,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 20),

          // Info Grid
          Row(
            children: [
              Expanded(
                child: _InfoColumn(
                  label: 'Program',
                  value: workoutType,
                  icon: Icons.fitness_center_rounded,
                ),
              ),
              Expanded(
                child: _InfoColumn(
                  label: 'Kesulitan',
                  value: difficulty.displayName,
                  icon: Icons.speed_rounded,
                  valueColor: difficulty.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _InfoColumn(
                  label: 'Sesi / Minggu',
                  value: '$sessionsPerWeek Kali',
                  icon: Icons.calendar_month_rounded,
                ),
              ),
              Expanded(
                child: _InfoColumn(
                  label: 'Fokus Utama',
                  value: weeklyFocus,
                  icon: Icons.track_changes_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  const _InfoColumn({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 18,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w800,
                  color: valueColor ?? AppColors.textPrimary,
                  fontSize: 13,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
