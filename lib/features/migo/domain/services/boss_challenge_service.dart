import '../models/boss_challenge.dart';
import '../../../training/domain/models/workout_exercise.dart';

class BossChallengeService {
  static WorkoutExercise _getExercise(String id) {
    return WorkoutExercise.presets.firstWhere(
      (ex) => ex.id == id,
      orElse: () => WorkoutExercise.presets.first,
    );
  }

  static List<BossChallenge> get challenges {
    return [
      BossChallenge(
        id: 'boss_day_7',
        milestoneDay: 7,
        title: 'Week 1 Boss Challenge',
        description: 'Selesaikan latihan full body ringan untuk membantu Migo naik level.',
        focus: 'Full Body',
        durationMinutes: 25,
        estimatedCaloriesBurned: 160.0,
        exercises: [
          _getExercise('ex_jumping_jack'),
          _getExercise('ex_squat'),
          _getExercise('ex_push_up'),
          _getExercise('ex_plank'),
          _getExercise('ex_glute_bridge'),
        ],
        xpReward: 75,
        badgeReward: 'Week 1 Complete',
      ),
      BossChallenge(
        id: 'boss_day_14',
        milestoneDay: 14,
        title: 'Week 2 Boss Challenge',
        description: 'Tingkatkan kekuatan otot tubuh bagian atas bersama Migo.',
        focus: 'Strength',
        durationMinutes: 30,
        estimatedCaloriesBurned: 200.0,
        exercises: [
          _getExercise('ex_incline_push_up'),
          _getExercise('ex_dumbbell_row'),
          _getExercise('ex_squat'),
          _getExercise('ex_superman'),
          _getExercise('ex_triceps_dip'),
        ],
        xpReward: 100,
        badgeReward: 'Week 2 Complete',
      ),
      BossChallenge(
        id: 'boss_day_21',
        milestoneDay: 21,
        title: 'Week 3 Boss Challenge',
        description: 'Tantangan kardio intens untuk membakar kalori ekstra.',
        focus: 'Cardio',
        durationMinutes: 25,
        estimatedCaloriesBurned: 220.0,
        exercises: [
          _getExercise('ex_jumping_jack'),
          _getExercise('ex_mountain_climber'),
          _getExercise('ex_crunches'),
          _getExercise('ex_lunges'),
          _getExercise('ex_cobra_stretch'),
        ],
        xpReward: 120,
        badgeReward: 'Week 3 Complete',
      ),
      BossChallenge(
        id: 'boss_day_30',
        milestoneDay: 30,
        title: 'Halfway Hero Challenge',
        description: 'Setengah jalan terlewati! Buktikan konsistensimu hari ini.',
        focus: 'Conditioning',
        durationMinutes: 35,
        estimatedCaloriesBurned: 250.0,
        exercises: [
          _getExercise('ex_squat'),
          _getExercise('ex_push_up'),
          _getExercise('ex_russian_twist'),
          _getExercise('ex_mountain_climber'),
          _getExercise('ex_plank'),
        ],
        xpReward: 150,
        badgeReward: 'Halfway Hero',
      ),
      BossChallenge(
        id: 'boss_day_45',
        milestoneDay: 45,
        title: 'Consistency Warrior Challenge',
        description: 'Tantangan tingkat lanjut untuk menguji ketahanan fisikmu.',
        focus: 'Strength & Conditioning',
        durationMinutes: 40,
        estimatedCaloriesBurned: 300.0,
        exercises: [
          _getExercise('ex_burpees'),
          _getExercise('ex_lunges'),
          _getExercise('ex_pull_up'),
          _getExercise('ex_decline_push_up'),
          _getExercise('ex_plank'),
        ],
        xpReward: 200,
        badgeReward: 'Consistency Warrior',
      ),
      BossChallenge(
        id: 'boss_day_60',
        milestoneDay: 60,
        title: 'Final Evolution Challenge',
        description: 'Tantangan puncak! Bantu Migo mencapai evolusi legendaris terakhir.',
        focus: 'Ultimate Full Body',
        durationMinutes: 45,
        estimatedCaloriesBurned: 350.0,
        exercises: [
          _getExercise('ex_burpees'),
          _getExercise('ex_squat'),
          _getExercise('ex_pull_up'),
          _getExercise('ex_chest_dip'),
          _getExercise('ex_plank'),
          _getExercise('ex_cat_cow'),
        ],
        xpReward: 250,
        badgeReward: 'Migo Ultimate Evolution',
      ),
    ];
  }

  static BossChallenge? getChallengeForDay(int day) {
    try {
      return challenges.firstWhere((c) => c.milestoneDay == day);
    } catch (_) {
      return null;
    }
  }

  static bool shouldShowBossChallenge(int currentDay, bool isCompleted) {
    final milestoneDays = [7, 14, 21, 30, 45, 60];
    return milestoneDays.contains(currentDay) && !isCompleted;
  }
}
