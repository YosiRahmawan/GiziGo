import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';

class WorkoutCard extends StatefulWidget {
  final String name;
  final String durationOrReps;
  final String difficulty;
  final String targetMuscle;
  final bool initialCompleted;
  final ValueChanged<bool>? onCompletedChanged;

  const WorkoutCard({
    super.key,
    required this.name,
    required this.durationOrReps,
    required this.difficulty,
    required this.targetMuscle,
    this.initialCompleted = false,
    this.onCompletedChanged,
  });

  @override
  State<WorkoutCard> createState() => _WorkoutCardState();
}

class _WorkoutCardState extends State<WorkoutCard> {
  late bool _isCompleted;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.initialCompleted;
  }

  Color _getDifficultyColor() {
    switch (widget.difficulty.toLowerCase()) {
      case 'beginner':
      case 'pemula':
        return AppColors.success;
      case 'intermediate':
      case 'menengah':
        return AppColors.warning;
      case 'advanced':
      case 'sulit':
        return AppColors.error;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final diffColor = _getDifficultyColor();

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
      color: _isCompleted ? AppColors.limeLight.withValues(alpha: 0.5) : AppColors.surface,
      child: Row(
        children: [
          // Completion checkbox
          IconButton(
            icon: Icon(
              _isCompleted ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
              color: _isCompleted ? AppColors.primary : AppColors.textTertiary,
              size: 28,
            ),
            onPressed: () {
              setState(() {
                _isCompleted = !_isCompleted;
              });
              if (widget.onCompletedChanged != null) {
                widget.onCompletedChanged!(_isCompleted);
              }
            },
          ),
          const SizedBox(width: 8),

          // Workout Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    decoration: _isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      widget.durationOrReps,
                      style: AppTextStyles.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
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
                      widget.targetMuscle,
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Difficulty Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: diffColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              widget.difficulty,
              style: AppTextStyles.caption.copyWith(
                color: diffColor,
                fontWeight: FontWeight.w700,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
