import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';

class WeeklySplitCard extends StatelessWidget {
  final Map<String, String> weeklySplit;

  const WeeklySplitCard({
    super.key,
    required this.weeklySplit,
  });

  String _getIndonesianToday() {
    final weekday = DateTime.now().weekday;
    switch (weekday) {
      case 1:
        return 'Senin';
      case 2:
        return 'Selasa';
      case 3:
        return 'Rabu';
      case 4:
        return 'Kamis';
      case 5:
        return 'Jumat';
      case 6:
        return 'Sabtu';
      case 7:
        return 'Minggu';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final todayName = _getIndonesianToday();
    final daysOrdered = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Split Latihan Mingguan',
          style: AppTextStyles.h3,
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: daysOrdered.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final day = daysOrdered[index];
              final workoutName = weeklySplit[day] ?? 'Rest (Pemulihan)';
              final isToday = day == todayName;
              final isRest = workoutName.toLowerCase().contains('rest');

              return SizedBox(
                width: 140,
                child: AppCard(
                  padding: const EdgeInsets.all(12),
                  color: isToday
                      ? AppColors.limeLight
                      : (isRest ? AppColors.surface.withValues(alpha: 0.7) : AppColors.surface),
                  border: isToday
                      ? Border.all(color: AppColors.primary, width: 1.5)
                      : Border.all(color: AppColors.border, width: 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            day,
                            style: AppTextStyles.caption.copyWith(
                              fontWeight: FontWeight.w800,
                              color: isToday ? AppColors.primary : AppColors.textSecondary,
                            ),
                          ),
                          if (isToday)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'HARI INI',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Text(
                          workoutName,
                          style: AppTextStyles.bodySmall.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isRest ? AppColors.textTertiary : AppColors.textPrimary,
                            fontSize: 12,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            isRest ? Icons.nightlight_round : Icons.fitness_center_rounded,
                            size: 14,
                            color: isRest ? AppColors.textTertiary : AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isRest ? 'Istirahat' : 'Latihan',
                            style: AppTextStyles.caption.copyWith(
                              fontSize: 10,
                              color: isRest ? AppColors.textTertiary : AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
