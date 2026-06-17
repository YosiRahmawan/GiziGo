import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/models/workout_exercise.dart';

class ExerciseProgressStrip extends StatelessWidget {
  final List<WorkoutExercise> exercises;
  final int currentIndex;
  final List<String> completedIds;

  const ExerciseProgressStrip({
    super.key,
    required this.exercises,
    required this.currentIndex,
    required this.completedIds,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: List.generate(exercises.length, (index) {
          final ex = exercises[index];
          final isCurrent = index == currentIndex;
          final isCompleted = completedIds.contains(ex.id) || index < currentIndex;

          Color borderColor = AppColors.border;
          Color bgColor = Colors.white;
          Color textColor = AppColors.textSecondary;
          Widget icon = Text(
            '${index + 1}',
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: isCurrent ? Colors.white : AppColors.textSecondary,
            ),
          );

          if (isCurrent) {
            borderColor = AppColors.primary;
            bgColor = AppColors.primary;
            textColor = AppColors.textPrimary;
          } else if (isCompleted) {
            borderColor = AppColors.success;
            bgColor = AppColors.success.withValues(alpha: 0.1);
            textColor = AppColors.success;
            icon = const Icon(
              Icons.check_rounded,
              color: AppColors.success,
              size: 14,
            );
          }

          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isCurrent ? bgColor : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: borderColor,
                width: isCurrent ? 2 : 1,
              ),
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: isCurrent ? Colors.white24 : bgColor,
                    shape: BoxShape.circle,
                    border: isCompleted
                        ? null
                        : Border.all(
                            color: isCurrent ? Colors.white : AppColors.border,
                            width: 1,
                          ),
                  ),
                  alignment: Alignment.center,
                  child: icon,
                ),
                const SizedBox(width: 8),
                Text(
                  ex.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: isCurrent ? FontWeight.w800 : FontWeight.bold,
                    color: isCurrent ? Colors.white : textColor,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
