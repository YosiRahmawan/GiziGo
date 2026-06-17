import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../domain/models/boss_challenge.dart';
import '../../../nutrition/presentation/providers/nutrition_provider.dart';

class MigoState {
  final int level;
  final int xp;
  final String mood;
  final String stage;
  final List<int> completedMilestones;
  final List<String> unlockedBadges;
  final List<String> completedDailyMissions;
  final bool isPopupDismissed;

  const MigoState({
    required this.level,
    required this.xp,
    required this.mood,
    required this.stage,
    required this.completedMilestones,
    required this.unlockedBadges,
    required this.completedDailyMissions,
    this.isPopupDismissed = false,
  });

  MigoState copyWith({
    int? level,
    int? xp,
    String? mood,
    String? stage,
    List<int>? completedMilestones,
    List<String>? unlockedBadges,
    List<String>? completedDailyMissions,
    bool? isPopupDismissed,
  }) {
    return MigoState(
      level: level ?? this.level,
      xp: xp ?? this.xp,
      mood: mood ?? this.mood,
      stage: stage ?? this.stage,
      completedMilestones: completedMilestones ?? this.completedMilestones,
      unlockedBadges: unlockedBadges ?? this.unlockedBadges,
      completedDailyMissions: completedDailyMissions ?? this.completedDailyMissions,
      isPopupDismissed: isPopupDismissed ?? this.isPopupDismissed,
    );
  }
}

class MigoNotifier extends Notifier<MigoState> {
  @override
  MigoState build() {
    final progress = LocalStorageService.loadMigoProgress();
    final completed = LocalStorageService.loadCompletedBossChallenges();
    final badges = LocalStorageService.loadUnlockedBadges();
    final dailyMissions = LocalStorageService.loadCompletedDailyMissions();

    return MigoState(
      level: progress?['level'] ?? 8,
      xp: progress?['xp'] ?? 810, // TODO: Connect to real XP database source in production
      mood: progress?['mood'] ?? 'Senang',
      stage: progress?['currentStage'] ?? 'Sprout',
      completedMilestones: completed,
      unlockedBadges: badges,
      completedDailyMissions: dailyMissions,
      isPopupDismissed: false,
    );
  }

  void addXp(int amount) {
    int newXp = state.xp + amount;
    int newLevel = state.level;
    String newStage = state.stage;

    // Standard levelling: 1000 XP per level
    if (newXp >= 1000) {
      newLevel += newXp ~/ 1000;
      newXp = newXp % 1000;

      // Handle evolution stage updates based on level
      if (newLevel >= 15) {
        newStage = 'Legend';
      } else if (newLevel >= 10) {
        newStage = 'Champion';
      } else if (newLevel >= 5) {
        newStage = 'Guardian';
      } else if (newLevel >= 3) {
        newStage = 'Sprout';
      } else {
        newStage = 'Seed';
      }
    }

    state = state.copyWith(
      xp: newXp,
      level: newLevel,
      stage: newStage,
    );

    LocalStorageService.saveMigoProgress(
      level: newLevel,
      xp: newXp,
      mood: state.mood,
      currentStage: newStage,
    );
  }

  void completeDailyMission(String missionId, int xpReward) {
    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    final compositeKey = '$todayStr:$missionId';

    // Constraint 2 & 3: Check if already completed today (idempotence)
    if (state.completedDailyMissions.contains(compositeKey)) {
      return;
    }

    final updatedMissions = List<String>.from(state.completedDailyMissions)..add(compositeKey);
    LocalStorageService.saveCompletedDailyMissions(updatedMissions);

    state = state.copyWith(
      completedDailyMissions: updatedMissions,
    );

    addXp(xpReward);
  }

  void completeBossChallenge(BossChallenge challenge) {
    // Constraint 3: Idempotent check
    if (state.completedMilestones.contains(challenge.milestoneDay)) {
      return;
    }

    final updatedMilestones = List<int>.from(state.completedMilestones)..add(challenge.milestoneDay);
    LocalStorageService.saveCompletedBossChallenges(updatedMilestones);

    // Constraint 6: Uniqueness check for badges
    final updatedBadges = List<String>.from(state.unlockedBadges);
    if (!updatedBadges.contains(challenge.badgeReward)) {
      updatedBadges.add(challenge.badgeReward);
      LocalStorageService.saveUnlockedBadges(updatedBadges);
    }

    // Update state & award XP
    state = state.copyWith(
      completedMilestones: updatedMilestones,
      unlockedBadges: updatedBadges,
    );

    addXp(challenge.xpReward);

    // Constraint 5: Add burned calories to nutritionProvider
    ref.read(nutritionProvider.notifier).addBurnedCalories(challenge.estimatedCaloriesBurned);
  }

  void dismissPopupForSession() {
    state = state.copyWith(isPopupDismissed: true);
  }
}

final migoProvider = NotifierProvider<MigoNotifier, MigoState>(MigoNotifier.new);
