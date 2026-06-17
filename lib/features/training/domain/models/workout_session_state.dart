import 'workout_plan.dart';

class WorkoutSessionState {
  final WorkoutPlan? workoutPlan;
  final int currentExerciseIndex;
  final int currentSet;
  final bool isRunning;
  final bool isResting;
  final int elapsedSeconds;
  final int restRemainingSeconds;
  final int setsPerExercise;
  final int repsPerSet;
  final int restSeconds;
  final List<String> completedExerciseIds;
  final int completedSets;
  final bool isCompleted;
  final String timerMode; // 'stopwatch' or 'countdown'

  const WorkoutSessionState({
    this.workoutPlan,
    this.currentExerciseIndex = 0,
    this.currentSet = 1,
    this.isRunning = false,
    this.isResting = false,
    this.elapsedSeconds = 0,
    this.restRemainingSeconds = 0,
    this.setsPerExercise = 3,
    this.repsPerSet = 12,
    this.restSeconds = 60,
    this.completedExerciseIds = const [],
    this.completedSets = 0,
    this.isCompleted = false,
    this.timerMode = 'stopwatch',
  });

  WorkoutSessionState copyWith({
    WorkoutPlan? workoutPlan,
    int? currentExerciseIndex,
    int? currentSet,
    bool? isRunning,
    bool? isResting,
    int? elapsedSeconds,
    int? restRemainingSeconds,
    int? setsPerExercise,
    int? repsPerSet,
    int? restSeconds,
    List<String>? completedExerciseIds,
    int? completedSets,
    bool? isCompleted,
    String? timerMode,
  }) {
    return WorkoutSessionState(
      workoutPlan: workoutPlan ?? this.workoutPlan,
      currentExerciseIndex: currentExerciseIndex ?? this.currentExerciseIndex,
      currentSet: currentSet ?? this.currentSet,
      isRunning: isRunning ?? this.isRunning,
      isResting: isResting ?? this.isResting,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      restRemainingSeconds: restRemainingSeconds ?? this.restRemainingSeconds,
      setsPerExercise: setsPerExercise ?? this.setsPerExercise,
      repsPerSet: repsPerSet ?? this.repsPerSet,
      restSeconds: restSeconds ?? this.restSeconds,
      completedExerciseIds: completedExerciseIds ?? this.completedExerciseIds,
      completedSets: completedSets ?? this.completedSets,
      isCompleted: isCompleted ?? this.isCompleted,
      timerMode: timerMode ?? this.timerMode,
    );
  }
}
