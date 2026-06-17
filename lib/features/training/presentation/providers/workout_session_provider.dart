import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/workout_plan.dart';
import '../../domain/models/workout_session_state.dart';
import '../../../nutrition/presentation/providers/nutrition_provider.dart';
import '../../../migo/presentation/providers/migo_provider.dart';
import '../../../migo/domain/models/boss_challenge.dart';

class WorkoutSessionNotifier extends Notifier<WorkoutSessionState> {
  Timer? _timer;
  BossChallenge? _activeBossChallenge;

  @override
  WorkoutSessionState build() {
    ref.onDispose(() {
      _timer?.cancel();
      _timer = null;
    });
    return const WorkoutSessionState();
  }

  void startSession(WorkoutPlan plan, BossChallenge? bossChallenge) {
    _timer?.cancel();
    _timer = null;
    _activeBossChallenge = bossChallenge;

    if (plan.exercises.isEmpty) return;

    final firstEx = plan.exercises.first;

    state = WorkoutSessionState(
      workoutPlan: plan,
      currentExerciseIndex: 0,
      currentSet: 1,
      isRunning: false,
      isResting: false,
      elapsedSeconds: 0,
      restRemainingSeconds: firstEx.restSeconds,
      setsPerExercise: firstEx.sets,
      repsPerSet: firstEx.reps,
      restSeconds: firstEx.restSeconds,
      completedExerciseIds: [],
      completedSets: 0,
      isCompleted: false,
      timerMode: 'stopwatch',
    );
  }

  void startTimer() {
    if (state.workoutPlan == null || state.isCompleted) return;
    if (_timer?.isActive == true) return;
    _timer?.cancel();

    state = state.copyWith(isRunning: true);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.isResting) {
        // Rest countdown: only decrement restRemainingSeconds
        // elapsedSeconds remains the total workout elapsed time
        if (state.restRemainingSeconds > 1) {
          state = state.copyWith(
            restRemainingSeconds: state.restRemainingSeconds - 1,
          );
        } else {
          // Rest ended — stop timer, user must tap to continue
          _timer?.cancel();
          _timer = null;
          _endRest();
        }
      } else {
        // Workout mode: increment total elapsed time
        state = state.copyWith(elapsedSeconds: state.elapsedSeconds + 1);
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(isRunning: false);
  }

  void resumeTimer() {
    startTimer();
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(isRunning: false);
  }

  void finishSet() {
    completeSet();
  }

  void endWorkout() {
    completeWorkoutSession();
  }

  void completeSet() {
    if (state.workoutPlan == null) return;
    _timer?.cancel();
    _timer = null;

    final nextCompletedSets = state.completedSets + 1;

    if (nextCompletedSets < state.setsPerExercise) {
      // Transition to rest mode
      // elapsedSeconds is NOT overwritten — it stays as total workout time
      // restRemainingSeconds is used for rest countdown display
      state = state.copyWith(
        completedSets: nextCompletedSets,
        isResting: true,
        isRunning: false,
        restRemainingSeconds: state.restSeconds,
      );
      // Auto-start rest countdown timer
      startTimer();
    } else {
      // Exercise fully completed
      _finishActiveExercise();
    }
  }

  void _endRest() {
    // Rest ended — transition to next set, timer does NOT auto-start
    // User must tap "Mulai" or "Lanjutkan" to continue
    state = state.copyWith(
      isResting: false,
      isRunning: false,
      currentSet: state.currentSet + 1,
      restRemainingSeconds: state.restSeconds,
    );
  }

  void skipRest() {
    _timer?.cancel();
    _timer = null;
    // Skip rest — transition to next set, timer does NOT auto-start
    // User must tap "Mulai" or "Lanjutkan" to continue
    state = state.copyWith(
      isResting: false,
      isRunning: false,
      currentSet: state.currentSet + 1,
      restRemainingSeconds: state.restSeconds,
    );
  }

  void _finishActiveExercise() {
    final plan = state.workoutPlan!;
    final currentEx = plan.exercises[state.currentExerciseIndex];
    final updatedCompletedIds = [...state.completedExerciseIds, currentEx.id];

    final nextIndex = state.currentExerciseIndex + 1;

    if (nextIndex < plan.exercises.length) {
      // Move to next exercise — timer does NOT auto-start
      // User must tap "Mulai" or "Lanjutkan" to start
      final nextEx = plan.exercises[nextIndex];
      state = state.copyWith(
        currentExerciseIndex: nextIndex,
        currentSet: 1,
        completedSets: 0,
        isResting: false,
        isRunning: false,
        completedExerciseIds: updatedCompletedIds,
        setsPerExercise: nextEx.sets,
        repsPerSet: nextEx.reps,
        restSeconds: nextEx.restSeconds,
        restRemainingSeconds: nextEx.restSeconds,
      );
    } else {
      // All exercises finished
      completeWorkoutSession();
    }
  }

  void skipExercise() {
    if (state.workoutPlan == null) return;
    _timer?.cancel();
    _timer = null;
    _finishActiveExercise();
  }

  void completeWorkoutSession() {
    _timer?.cancel();
    _timer = null;
    final plan = state.workoutPlan;
    if (plan == null) return;

    final double burnedCalories = plan.estimatedCaloriesBurned;

    // 1. Add burned calories to daily nutrition provider
    ref.read(nutritionProvider.notifier).addBurnedCalories(burnedCalories);

    // 2. Award XP and badge if it is a Boss Challenge, otherwise standard XP
    if (_activeBossChallenge != null) {
      ref.read(migoProvider.notifier).completeBossChallenge(_activeBossChallenge!);
    } else {
      ref.read(migoProvider.notifier).addXp(30);
    }

    state = state.copyWith(
      isCompleted: true,
      isRunning: false,
      completedExerciseIds: plan.exercises.map((e) => e.id).toList(),
    );
  }

  void adjustSettings({
    required int sets,
    required int reps,
    required int rest,
    required String timerMode,
  }) {
    state = state.copyWith(
      setsPerExercise: sets,
      repsPerSet: reps,
      restSeconds: rest,
      timerMode: timerMode,
    );
  }
}

final workoutSessionProvider =
    NotifierProvider<WorkoutSessionNotifier, WorkoutSessionState>(WorkoutSessionNotifier.new);
