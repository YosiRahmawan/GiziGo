import 'muscle_focus.dart';
import 'workout_difficulty.dart';

class CustomWorkoutSchedule {
  final String id;
  final String dayOfWeek;
  final String title;
  final MuscleFocus focus;
  final WorkoutDifficulty difficulty;
  final List<String> exerciseIds;
  final int durationMinutes;

  const CustomWorkoutSchedule({
    required this.id,
    required this.dayOfWeek,
    required this.title,
    required this.focus,
    required this.difficulty,
    required this.exerciseIds,
    required this.durationMinutes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dayOfWeek': dayOfWeek,
      'title': title,
      'focus': focus.name,
      'difficulty': difficulty.name,
      'exerciseIds': exerciseIds,
      'durationMinutes': durationMinutes,
    };
  }

  factory CustomWorkoutSchedule.fromJson(Map<String, dynamic> json) {
    return CustomWorkoutSchedule(
      id: json['id'] as String,
      dayOfWeek: json['dayOfWeek'] as String,
      title: json['title'] as String,
      focus: MuscleFocus.values.firstWhere(
        (e) => e.name == json['focus'],
        orElse: () => MuscleFocus.fullBody,
      ),
      difficulty: WorkoutDifficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => WorkoutDifficulty.pemula,
      ),
      exerciseIds: List<String>.from(json['exerciseIds'] as List),
      durationMinutes: json['durationMinutes'] as int,
    );
  }
}
