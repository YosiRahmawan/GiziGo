import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/local_storage_service.dart';

// TODO: Rename this provider to userProfileProvider or userHealthProfileProvider
// when the project is more stable. Currently it serves as the shared user
// health/profile state across Profile, Home dashboard, and all calculation screens.

enum Gender { male, female }

enum ActivityLevel {
  sedentary,
  lightlyActive,
  moderatelyActive,
  veryActive,
  extraActive
}

enum Somatotype { ectomorph, mesomorph, endomorph }

enum FitnessGoal { bulking, cutting, maintain, leanBody }

class OnboardingState {
  final Gender gender;
  final int age;
  final double height; // cm
  final double weight; // kg
  final ActivityLevel activityLevel;
  final Somatotype somatotype;
  final FitnessGoal goal;
  final String userName;
  final String email;

  // Streak Progress
  final int currentStreak;
  final int longestStreak;
  final int challengeDay;

  const OnboardingState({
    this.gender = Gender.male,
    this.age = 25,
    this.height = 170.0,
    this.weight = 65.0,
    this.activityLevel = ActivityLevel.moderatelyActive,
    this.somatotype = Somatotype.mesomorph,
    this.goal = FitnessGoal.maintain,
    this.userName = 'User',
    this.email = '',
    this.currentStreak = 12,
    this.longestStreak = 30,
    this.challengeDay = 12,
  });

  OnboardingState copyWith({
    Gender? gender,
    int? age,
    double? height,
    double? weight,
    ActivityLevel? activityLevel,
    Somatotype? somatotype,
    FitnessGoal? goal,
    String? userName,
    String? email,
    int? currentStreak,
    int? longestStreak,
    int? challengeDay,
  }) {
    return OnboardingState(
      gender: gender ?? this.gender,
      age: age ?? this.age,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      activityLevel: activityLevel ?? this.activityLevel,
      somatotype: somatotype ?? this.somatotype,
      goal: goal ?? this.goal,
      userName: userName ?? this.userName,
      email: email ?? this.email,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      challengeDay: challengeDay ?? this.challengeDay,
    );
  }

  // ── Calculated metrics ──

  double get bmi {
    if (height <= 0) return 0;
    final heightInMeters = height / 100.0;
    return weight / (heightInMeters * heightInMeters);
  }

  String get bmiCategory {
    final val = bmi;
    if (val < 18.5) return 'Underweight';
    if (val < 25.0) return 'Ideal';
    if (val < 30.0) return 'Overweight';
    return 'Obese';
  }

  String get bmiCategoryIndonesian {
    final val = bmi;
    if (val < 18.5) return 'Kurang Berat Badan';
    if (val < 25.0) return 'Berat Badan Ideal';
    if (val < 30.0) return 'Kelebihan Berat Badan';
    return 'Obesitas';
  }

  double get bmr {
    // Mifflin-St Jeor Formula
    if (gender == Gender.male) {
      return (10.0 * weight) + (6.25 * height) - (5.0 * age) + 5.0;
    } else {
      return (10.0 * weight) + (6.25 * height) - (5.0 * age) - 161.0;
    }
  }

  double get tdee {
    final baseBmr = bmr;
    switch (activityLevel) {
      case ActivityLevel.sedentary:
        return baseBmr * 1.2;
      case ActivityLevel.lightlyActive:
        return baseBmr * 1.375;
      case ActivityLevel.moderatelyActive:
        return baseBmr * 1.55;
      case ActivityLevel.veryActive:
        return baseBmr * 1.725;
      case ActivityLevel.extraActive:
        return baseBmr * 1.9;
    }
  }

  double get adjustedCalorieTarget {
    final baseTdee = tdee;
    switch (goal) {
      case FitnessGoal.bulking:
        return baseTdee + 500.0;
      case FitnessGoal.cutting:
        return baseTdee - 500.0;
      case FitnessGoal.maintain:
        return baseTdee;
      case FitnessGoal.leanBody:
        return baseTdee - 200.0;
    }
  }
}

class OnboardingNotifier extends Notifier<OnboardingState> {
  @override
  OnboardingState build() {
    return _loadPersistedState();
  }

  OnboardingState _loadPersistedState() {
    try {
      final onboardingData = LocalStorageService.loadOnboardingData();
      final goalString = LocalStorageService.loadGoal();
      final streakData = LocalStorageService.loadStreak();

      if (onboardingData == null) {
        return const OnboardingState();
      }

      // Parse Gender
      final gender = Gender.values.firstWhere(
        (g) => g.name == onboardingData['gender'],
        orElse: () => Gender.male,
      );

      // Parse ActivityLevel
      final activityLevel = ActivityLevel.values.firstWhere(
        (a) => a.name == onboardingData['activityLevel'],
        orElse: () => ActivityLevel.moderatelyActive,
      );

      // Parse Somatotype
      final somatotype = Somatotype.values.firstWhere(
        (s) => s.name == onboardingData['somatotype'],
        orElse: () => Somatotype.mesomorph,
      );

      // Parse FitnessGoal
      final goal = goalString != null
          ? FitnessGoal.values.firstWhere(
              (g) => g.name == goalString,
              orElse: () => FitnessGoal.maintain,
            )
          : FitnessGoal.maintain;

      return OnboardingState(
        gender: gender,
        age: onboardingData['age'] ?? 25,
        height: onboardingData['height'] ?? 170.0,
        weight: onboardingData['weight'] ?? 65.0,
        activityLevel: activityLevel,
        somatotype: somatotype,
        goal: goal,
        userName: onboardingData['username'] ?? 'User',
        email: LocalStorageService.loadEmail(),
        currentStreak: streakData?['currentStreak'] ?? 12,
        longestStreak: streakData?['longestStreak'] ?? 30,
        challengeDay: streakData?['challengeDay'] ?? 12,
      );
    } catch (e) {
      // Fallback in case of parse errors
      return const OnboardingState();
    }
  }

  void _persistState(OnboardingState newState) {
    LocalStorageService.saveOnboardingData(
      gender: newState.gender.name,
      age: newState.age,
      height: newState.height,
      weight: newState.weight,
      activityLevel: newState.activityLevel.name,
      somatotype: newState.somatotype.name,
      username: newState.userName,
    );
    LocalStorageService.saveEmail(newState.email);
    LocalStorageService.saveGoal(newState.goal.name);
    LocalStorageService.saveStreak(
      currentStreak: newState.currentStreak,
      longestStreak: newState.longestStreak,
      challengeDay: newState.challengeDay,
    );
  }

  void updateGender(Gender gender) {
    state = state.copyWith(gender: gender);
    _persistState(state);
  }

  void updateAge(int age) {
    state = state.copyWith(age: age);
    _persistState(state);
  }

  void updateHeight(double height) {
    state = state.copyWith(height: height);
    _persistState(state);
  }

  void updateWeight(double weight) {
    state = state.copyWith(weight: weight);
    _persistState(state);
  }

  void updateActivityLevel(ActivityLevel level) {
    state = state.copyWith(activityLevel: level);
    _persistState(state);
  }

  void updateSomatotype(Somatotype type) {
    state = state.copyWith(somatotype: type);
    _persistState(state);
  }

  void updateGoal(FitnessGoal goal) {
    state = state.copyWith(goal: goal);
    _persistState(state);
  }

  void updateUserName(String name) {
    state = state.copyWith(userName: name);
    _persistState(state);
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
    _persistState(state);
  }

  /// Batch update for Edit Profile screen.
  /// Updates all profile fields atomically and persists once.
  /// BMI/BMR/TDEE/target calories auto-recalculate as computed getters.
  void updateProfile({
    required String userName,
    required String email,
    required Gender gender,
    required int age,
    required double height,
    required double weight,
  }) {
    state = state.copyWith(
      userName: userName,
      email: email,
      gender: gender,
      age: age,
      height: height,
      weight: weight,
    );
    _persistState(state);
  }

  void updateStreak(int current, int longest) {
    state = state.copyWith(
      currentStreak: current,
      longestStreak: longest,
    );
    _persistState(state);
  }

  void incrementChallengeDay() {
    state = state.copyWith(challengeDay: state.challengeDay + 1);
    _persistState(state);
  }

  void reset() {
    state = const OnboardingState();
    _persistState(state);
    LocalStorageService.saveOnboardingCompleted(false);
    LocalStorageService.saveGoalSelected(false);
  }
}

final onboardingProvider =
    NotifierProvider<OnboardingNotifier, OnboardingState>(OnboardingNotifier.new);
