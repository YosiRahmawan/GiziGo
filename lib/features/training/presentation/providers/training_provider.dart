import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../onboarding/providers/onboarding_provider.dart';
import '../../domain/models/custom_workout_schedule.dart';
import '../../domain/models/muscle_focus.dart';
import '../../domain/models/workout_exercise.dart';
import '../../domain/models/workout_plan.dart';
import '../../domain/services/workout_recommendation_service.dart';
import '../../../nutrition/presentation/providers/nutrition_provider.dart';
import '../../../migo/presentation/providers/migo_provider.dart';

class TrainingState {
  final MuscleFocus selectedFocusMuscle;
  final WorkoutPlan todayPlan;
  final Map<String, String> weeklySplit;
  final String coachInsight;
  final List<WorkoutExercise> workoutLibrary;
  final List<CustomWorkoutSchedule> customSchedules;

  const TrainingState({
    required this.selectedFocusMuscle,
    required this.todayPlan,
    required this.weeklySplit,
    required this.coachInsight,
    required this.workoutLibrary,
    required this.customSchedules,
  });

  TrainingState copyWith({
    MuscleFocus? selectedFocusMuscle,
    WorkoutPlan? todayPlan,
    Map<String, String>? weeklySplit,
    String? coachInsight,
    List<WorkoutExercise>? workoutLibrary,
    List<CustomWorkoutSchedule>? customSchedules,
  }) {
    return TrainingState(
      selectedFocusMuscle: selectedFocusMuscle ?? this.selectedFocusMuscle,
      todayPlan: todayPlan ?? this.todayPlan,
      weeklySplit: weeklySplit ?? this.weeklySplit,
      coachInsight: coachInsight ?? this.coachInsight,
      workoutLibrary: workoutLibrary ?? this.workoutLibrary,
      customSchedules: customSchedules ?? this.customSchedules,
    );
  }
}

class TrainingNotifier extends Notifier<TrainingState> {
  static const String _schedulesKey = 'custom_workout_schedules';

  @override
  TrainingState build() {
    // Watch user's onboarding state to dynamically adjust recommended workouts
    final userState = ref.watch(onboardingProvider);
    final rec = WorkoutRecommendationService.getRecommendation(userState);

    // Initial state with presets
    final initialState = TrainingState(
      selectedFocusMuscle: MuscleFocus.fullBody,
      todayPlan: rec.recommendedPlan,
      weeklySplit: rec.weeklySplit,
      coachInsight: rec.coachInsight,
      workoutLibrary: WorkoutExercise.presets,
      customSchedules: [],
    );

    // Load custom schedules asynchronously
    _loadCustomSchedules();

    return initialState;
  }

  void selectFocusMuscle(MuscleFocus focus) {
    state = state.copyWith(selectedFocusMuscle: focus);
  }

  Future<void> _loadCustomSchedules() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final listJson = prefs.getStringList(_schedulesKey);
      if (listJson != null) {
        final schedules = listJson
            .map((item) => CustomWorkoutSchedule.fromJson(
                jsonDecode(item) as Map<String, dynamic>))
            .toList();
        state = state.copyWith(customSchedules: schedules);
      }
    } catch (_) {
      // Fail silently
    }
  }

  Future<void> addCustomSchedule(CustomWorkoutSchedule schedule) async {
    final updated = [...state.customSchedules, schedule];
    state = state.copyWith(customSchedules: updated);
    await _saveCustomSchedules(updated);
  }

  Future<void> deleteCustomSchedule(String id) async {
    final updated = state.customSchedules.where((s) => s.id != id).toList();
    state = state.copyWith(customSchedules: updated);
    await _saveCustomSchedules(updated);
  }

  Future<void> _saveCustomSchedules(List<CustomWorkoutSchedule> list) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final listJson = list.map((item) => jsonEncode(item.toJson())).toList();
      await prefs.setStringList(_schedulesKey, listJson);
    } catch (_) {
      // Fail silently
    }
  }

  void completeWorkout(double calories) {
    // 1. Add burned calories to daily nutrition state
    ref.read(nutritionProvider.notifier).addBurnedCalories(calories);

    // 2. Add XP for Migo Coach
    ref.read(migoProvider.notifier).addXp(30);
  }
}

final trainingProvider = NotifierProvider<TrainingNotifier, TrainingState>(TrainingNotifier.new);
