import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/models/workout_exercise.dart';
import '../../domain/models/muscle_focus.dart';

class WorkoutLibrarySection extends StatelessWidget {
  final List<WorkoutExercise> exercises;
  final MuscleFocus selectedFocus;

  const WorkoutLibrarySection({
    super.key,
    required this.exercises,
    required this.selectedFocus,
  });

  @override
  Widget build(BuildContext context) {
    final filtered = selectedFocus == MuscleFocus.fullBody
        ? exercises
        : exercises.where((e) => e.muscleFocus == selectedFocus).toList();

    final itemCount = filtered.isEmpty ? 2 : filtered.length + 1;

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Perpustakaan Gerakan',
                    style: AppTextStyles.h3,
                  ),
                  Text(
                    '${filtered.length} gerakan',
                    style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          }

          if (filtered.isEmpty) {
            return AppCard(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'Tidak ada gerakan untuk kategori ini.',
                  style: AppTextStyles.bodySmall,
                ),
              ),
            );
          }

          final ex = filtered[index - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: _ExerciseCard(exercise: ex),
          );
        },
        childCount: itemCount,
      ),
    );
  }
}

class _ExerciseCard extends StatefulWidget {
  final WorkoutExercise exercise;

  const _ExerciseCard({
    required this.exercise,
  });

  @override
  State<_ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends State<_ExerciseCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final ex = widget.exercise;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tappable Header Info
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                // Focus Badge Icon
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getIconForFocus(ex.muscleFocus),
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),

                // Text Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ex.name,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '${ex.durationMinutes} mnt',
                            style: AppTextStyles.caption.copyWith(fontSize: 11),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: AppColors.textTertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${ex.estimatedCaloriesBurned.toInt()} kcal',
                            style: AppTextStyles.caption.copyWith(fontSize: 11),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: AppColors.textTertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            ex.muscleFocus.displayName,
                            style: AppTextStyles.caption.copyWith(fontSize: 11),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Expand / Collapse Chevron
                Icon(
                  _isExpanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),

          // Collapsible Content
          if (_isExpanded) ...[
            const SizedBox(height: 16),
            Container(
              height: 1,
              color: AppColors.border,
            ),
            const SizedBox(height: 12),

            // Tool and Difficulty Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.construction_rounded, size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      'Alat: ${ex.equipment}',
                      style: AppTextStyles.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: ex.difficulty.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    ex.difficulty.displayName,
                    style: AppTextStyles.caption.copyWith(
                      color: ex.difficulty.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Instructions Title
            Text(
              'Langkah Gerakan:',
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),

            // Instruction steps
            ...ex.instructions.map((step) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                      Expanded(
                        child: Text(
                          step,
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: 13,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );
  }

  IconData _getIconForFocus(MuscleFocus focus) {
    switch (focus) {
      case MuscleFocus.fullBody:
        return Icons.accessibility_new_rounded;
      case MuscleFocus.dada:
        return Icons.sports_gymnastics_rounded;
      case MuscleFocus.punggung:
        return Icons.back_hand_rounded;
      case MuscleFocus.kaki:
        return Icons.directions_walk_rounded;
      case MuscleFocus.perut:
        return Icons.grid_view_rounded;
      case MuscleFocus.bahu:
        return Icons.emoji_people_rounded;
      case MuscleFocus.lengan:
        return Icons.fitness_center_rounded;
      case MuscleFocus.cardio:
        return Icons.directions_run_rounded;
      case MuscleFocus.mobility:
        return Icons.self_improvement_rounded;
    }
  }
}
