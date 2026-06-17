import '../../../training/domain/models/workout_exercise.dart';

class BossChallenge {
  final String id;
  final int milestoneDay;
  final String title;
  final String description;
  final String focus;
  final int durationMinutes;
  final double estimatedCaloriesBurned;
  final List<WorkoutExercise> exercises;
  final int xpReward;
  final String badgeReward;
  final bool isCompleted;

  const BossChallenge({
    required this.id,
    required this.milestoneDay,
    required this.title,
    required this.description,
    required this.focus,
    required this.durationMinutes,
    required this.estimatedCaloriesBurned,
    required this.exercises,
    required this.xpReward,
    required this.badgeReward,
    this.isCompleted = false,
  });

  BossChallenge copyWith({
    String? id,
    int? milestoneDay,
    String? title,
    String? description,
    String? focus,
    int? durationMinutes,
    double? estimatedCaloriesBurned,
    List<WorkoutExercise>? exercises,
    int? xpReward,
    String? badgeReward,
    bool? isCompleted,
  }) {
    return BossChallenge(
      id: id ?? this.id,
      milestoneDay: milestoneDay ?? this.milestoneDay,
      title: title ?? this.title,
      description: description ?? this.description,
      focus: focus ?? this.focus,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      estimatedCaloriesBurned: estimatedCaloriesBurned ?? this.estimatedCaloriesBurned,
      exercises: exercises ?? this.exercises,
      xpReward: xpReward ?? this.xpReward,
      badgeReward: badgeReward ?? this.badgeReward,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
