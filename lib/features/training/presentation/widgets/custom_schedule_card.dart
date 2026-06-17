import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/models/custom_workout_schedule.dart';

class CustomScheduleCard extends StatelessWidget {
  final List<CustomWorkoutSchedule> schedules;
  final VoidCallback onCreateSchedule;
  final ValueChanged<String> onDeleteSchedule;

  const CustomScheduleCard({
    super.key,
    required this.schedules,
    required this.onCreateSchedule,
    required this.onDeleteSchedule,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Jadwal Latihan Saya',
              style: AppTextStyles.h3,
            ),
            if (schedules.isNotEmpty)
              TextButton.icon(
                onPressed: onCreateSchedule,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Tambah'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),

        if (schedules.isEmpty)
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  color: AppColors.textTertiary,
                  size: 40,
                ),
                const SizedBox(height: 12),
                Text(
                  'Belum ada jadwal pribadi.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Buat jadwal latihan sesuai rutinitasmu.',
                  style: AppTextStyles.bodySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: onCreateSchedule,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Buat Jadwal'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: schedules.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final schedule = schedules[index];

              return AppCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Day Circle Badge
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.limeLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        schedule.dayOfWeek.substring(0, 3),
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            schedule.title,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Text(
                                  schedule.focus.displayName,
                                  style: AppTextStyles.caption.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(Icons.timer_outlined, size: 14, color: AppColors.textSecondary),
                              const SizedBox(width: 2),
                              Text(
                                '${schedule.durationMinutes} mnt',
                                style: AppTextStyles.caption.copyWith(fontSize: 11),
                              ),
                              const SizedBox(width: 8),
                              Icon(Icons.fitness_center_rounded, size: 14, color: AppColors.textSecondary),
                              const SizedBox(width: 2),
                              Text(
                                '${schedule.exerciseIds.length} gerak',
                                style: AppTextStyles.caption.copyWith(fontSize: 11),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Delete Icon Button
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 22),
                      onPressed: () => onDeleteSchedule(schedule.id),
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
