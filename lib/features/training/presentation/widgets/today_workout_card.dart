import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/models/workout_plan.dart';

class TodayWorkoutCard extends StatelessWidget {
  final WorkoutPlan plan;

  const TodayWorkoutCard({
    super.key,
    required this.plan,
  });



  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Tag + Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.limeLight,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.today_rounded, color: AppColors.limeDark, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      'HARI INI',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.limeDark,
                        fontWeight: FontWeight.w800,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: plan.difficulty.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  plan.difficulty.displayName,
                  style: AppTextStyles.caption.copyWith(
                    color: plan.difficulty.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Workout Title & Description
          Text(
            plan.title,
            style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            plan.description,
            style: AppTextStyles.bodySmall,
          ),
          const SizedBox(height: 16),

          // Quick stats
          Row(
            children: [
              _StatBadge(
                icon: Icons.timer_outlined,
                value: '${plan.durationMinutes} menit',
                label: 'Durasi',
              ),
              const SizedBox(width: 16),
              _StatBadge(
                icon: Icons.local_fire_department_rounded,
                value: '${plan.estimatedCaloriesBurned.toInt()} kcal',
                label: 'Estimasi Burn',
                iconColor: AppColors.error,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Exercise List Preview
          Text(
            'Daftar Gerakan (${plan.exercises.length} latihan):',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: plan.exercises.length,
            itemBuilder: (context, index) {
              final ex = plan.exercises[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        ex.name,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      '${ex.durationMinutes} mnt',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          // CTA Button
          SizedBox(
            width: double.infinity,
            child: AppButton.primary(
              text: 'Mulai Latihan',
              onPressed: () {
                context.push(
                  '/training/session',
                  extra: {
                    'workoutPlan': plan,
                    'bossChallenge': null,
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color? iconColor;

  const _StatBadge({
    required this.icon,
    required this.value,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: iconColor ?? AppColors.primary),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.caption.copyWith(fontSize: 10),
              ),
              Text(
                value,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
