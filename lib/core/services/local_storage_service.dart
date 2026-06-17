import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static late SharedPreferences _prefs;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ── ONBOARDING DATA ──

  static Future<void> saveOnboardingData({
    required String gender,
    required int age,
    required double height,
    required double weight,
    required String activityLevel,
    required String somatotype,
    required String username,
  }) async {
    await _prefs.setString('onboarding_gender', gender);
    await _prefs.setInt('onboarding_age', age);
    await _prefs.setDouble('onboarding_height', height);
    await _prefs.setDouble('onboarding_weight', weight);
    await _prefs.setString('onboarding_activityLevel', activityLevel);
    await _prefs.setString('onboarding_somatotype', somatotype);
    await _prefs.setString('onboarding_username', username);
    await _prefs.setString('onboarding_lastUpdated', DateTime.now().toIso8601String());
  }

  static Map<String, dynamic>? loadOnboardingData() {
    if (!_prefs.containsKey('onboarding_gender')) {
      return null;
    }
    return {
      'gender': _prefs.getString('onboarding_gender'),
      'age': _prefs.getInt('onboarding_age'),
      'height': _prefs.getDouble('onboarding_height'),
      'weight': _prefs.getDouble('onboarding_weight'),
      'activityLevel': _prefs.getString('onboarding_activityLevel'),
      'somatotype': _prefs.getString('onboarding_somatotype'),
      'username': _prefs.getString('onboarding_username'),
      'lastUpdated': _prefs.getString('onboarding_lastUpdated'),
    };
  }

  // ── GOAL ──

  static Future<void> saveGoal(String goal) async {
    await _prefs.setString('fitness_goal', goal);
  }

  static String? loadGoal() {
    return _prefs.getString('fitness_goal');
  }

  // ── MIGO PROGRESS ──

  static Future<void> saveMigoProgress({
    required int level,
    required int xp,
    required String mood,
    required String currentStage,
  }) async {
    await _prefs.setInt('migo_level', level);
    await _prefs.setInt('migo_xp', xp);
    await _prefs.setString('migo_mood', mood);
    await _prefs.setString('migo_stage', currentStage);
  }

  static Map<String, dynamic>? loadMigoProgress() {
    if (!_prefs.containsKey('migo_level')) {
      return null;
    }
    return {
      'level': _prefs.getInt('migo_level'),
      'xp': _prefs.getInt('migo_xp'),
      'mood': _prefs.getString('migo_mood'),
      'currentStage': _prefs.getString('migo_stage'),
    };
  }

  // ── STREAK DATA ──

  static Future<void> saveStreak({
    required int currentStreak,
    required int longestStreak,
    required int challengeDay,
  }) async {
    await _prefs.setInt('streak_current', currentStreak);
    await _prefs.setInt('streak_longest', longestStreak);
    await _prefs.setInt('streak_challengeDay', challengeDay);
  }

  static Map<String, dynamic>? loadStreak() {
    if (!_prefs.containsKey('streak_current')) {
      return null;
    }
    return {
      'currentStreak': _prefs.getInt('streak_current'),
      'longestStreak': _prefs.getInt('streak_longest'),
      'challengeDay': _prefs.getInt('streak_challengeDay'),
    };
  }

  // ── ONBOARDING COMPLETION STATUS ──

  static Future<void> saveOnboardingCompleted(bool completed) async {
    await _prefs.setBool('is_onboarding_completed', completed);
  }

  static bool hasCompletedOnboarding() {
    return _prefs.getBool('is_onboarding_completed') ?? false;
  }

  static Future<void> saveGoalSelected(bool selected) async {
    await _prefs.setBool('is_goal_selected', selected);
  }

  static bool hasSelectedGoal() {
    return _prefs.getBool('is_goal_selected') ?? false;
  }

  // ── LOGIN STATUS ──

  static Future<void> saveLoginStatus(bool isLoggedIn) async {
    await _prefs.setBool('is_logged_in', isLoggedIn);
  }

  static bool isLoggedIn() {
    return _prefs.getBool('is_logged_in') ?? false;
  }

  // ── BOSS CHALLENGE COMPLETION ──

  static Future<void> saveCompletedBossChallenges(List<int> milestones) async {
    final strList = milestones.map((m) => m.toString()).toList();
    await _prefs.setStringList('completed_boss_challenges', strList);
  }

  static List<int> loadCompletedBossChallenges() {
    final strList = _prefs.getStringList('completed_boss_challenges') ?? [];
    return strList.map((s) => int.tryParse(s) ?? 0).where((m) => m > 0).toList();
  }

  // ── UNLOCKED BADGES ──

  static Future<void> saveUnlockedBadges(List<String> badges) async {
    await _prefs.setStringList('unlocked_badges', badges);
  }

  static List<String> loadUnlockedBadges() {
    return _prefs.getStringList('unlocked_badges') ?? [];
  }

  // ── COMPLETED DAILY MISSIONS ──

  static Future<void> saveCompletedDailyMissions(List<String> missions) async {
    await _prefs.setStringList('completed_daily_missions', missions);
  }

  static List<String> loadCompletedDailyMissions() {
    return _prefs.getStringList('completed_daily_missions') ?? [];
  }

  // ── USER EMAIL (local display only) ──

  static Future<void> saveEmail(String email) async {
    await _prefs.setString('user_email', email);
  }

  static String loadEmail() {
    return _prefs.getString('user_email') ?? '';
  }

  // ── CLEAR DATA ──

  static Future<void> clearAllData() async {
    await _prefs.clear();
  }

  /// Clears only the login session flag.
  /// Used by "Keluar Akun" to preserve profile/onboarding data.
  static Future<void> clearLoginOnly() async {
    await _prefs.setBool('is_logged_in', false);
  }
}
