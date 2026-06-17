import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gizigo/core/services/local_storage_service.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalStorageService.init();
  });

  group('LocalStorageService Tests', () {
    test('Onboarding data saving and loading', () async {
      await LocalStorageService.saveOnboardingData(
        gender: 'female',
        age: 30,
        height: 165.0,
        weight: 55.0,
        activityLevel: 'veryActive',
        somatotype: 'ectomorph',
        username: 'Budi',
      );

      final data = LocalStorageService.loadOnboardingData();
      expect(data, isNotNull);
      expect(data!['gender'], 'female');
      expect(data['age'], 30);
      expect(data['height'], 165.0);
      expect(data['weight'], 55.0);
      expect(data['activityLevel'], 'veryActive');
      expect(data['somatotype'], 'ectomorph');
      expect(data['username'], 'Budi');
      expect(data['lastUpdated'], isNotNull);
    });

    test('Goal saving and loading', () async {
      await LocalStorageService.saveGoal('bulking');
      final goal = LocalStorageService.loadGoal();
      expect(goal, 'bulking');
    });

    test('Migo progress saving and loading', () async {
      await LocalStorageService.saveMigoProgress(
        level: 12,
        xp: 450,
        mood: 'Semangat! 🔥',
        currentStage: 'Champion',
      );

      final migo = LocalStorageService.loadMigoProgress();
      expect(migo, isNotNull);
      expect(migo!['level'], 12);
      expect(migo['xp'], 450);
      expect(migo['mood'], 'Semangat! 🔥');
      expect(migo['currentStage'], 'Champion');
    });

    test('Clear all data resets preferences', () async {
      await LocalStorageService.saveGoal('cutting');
      await LocalStorageService.clearAllData();
      final goal = LocalStorageService.loadGoal();
      expect(goal, isNull);
    });
  });
}
