import '../../../onboarding/providers/onboarding_provider.dart';
import 'workout_difficulty.dart';
import 'muscle_focus.dart';
import 'workout_exercise.dart';

class WorkoutPlan {
  final String id;
  final String title;
  final String description;
  final FitnessGoal goalType;
  final WorkoutDifficulty difficulty;
  final MuscleFocus focus;
  final int durationMinutes;
  final double estimatedCaloriesBurned;
  final List<WorkoutExercise> exercises;
  final String reason;

  const WorkoutPlan({
    required this.id,
    required this.title,
    required this.description,
    required this.goalType,
    required this.difficulty,
    required this.focus,
    required this.durationMinutes,
    required this.estimatedCaloriesBurned,
    required this.exercises,
    required this.reason,
  });

  WorkoutPlan copyWith({
    String? id,
    String? title,
    String? description,
    FitnessGoal? goalType,
    WorkoutDifficulty? difficulty,
    MuscleFocus? focus,
    int? durationMinutes,
    double? estimatedCaloriesBurned,
    List<WorkoutExercise>? exercises,
    String? reason,
  }) {
    return WorkoutPlan(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      goalType: goalType ?? this.goalType,
      difficulty: difficulty ?? this.difficulty,
      focus: focus ?? this.focus,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      estimatedCaloriesBurned: estimatedCaloriesBurned ?? this.estimatedCaloriesBurned,
      exercises: exercises ?? this.exercises,
      reason: reason ?? this.reason,
    );
  }
}
