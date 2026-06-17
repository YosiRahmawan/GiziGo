import '../../onboarding/providers/onboarding_provider.dart';

/// Representation of the automatic goal recommendation generated for the user.
class GoalRecommendation {
  final FitnessGoal recommendedGoal;
  final String title;
  final String reason;
  final String calorieAdjustmentLabel;
  final String disclaimer;
  final bool isMedicalDisclaimerRequired;

  const GoalRecommendation({
    required this.recommendedGoal,
    required this.title,
    required this.reason,
    required this.calorieAdjustmentLabel,
    this.disclaimer = '',
    this.isMedicalDisclaimerRequired = false,
  });
}

/// Service that computes the recommended fitness goal and copywriting.
class GoalRecommendationService {
  GoalRecommendationService._();

  /// Calculates the best fit goal for a user based on their physical metrics.
  static GoalRecommendation calculate({
    required double bmi,
    required ActivityLevel activityLevel,
    required Somatotype somatotype,
  }) {
    if (bmi < 18.5) {
      final isEctomorph = somatotype == Somatotype.ectomorph;
      final minSurplus = isEctomorph ? 330 : 300;
      final maxSurplus = isEctomorph ? 550 : 500;
      return GoalRecommendation(
        recommendedGoal: FitnessGoal.bulking,
        title: 'Bulking',
        reason: 'Berat badan Anda berada di bawah rentang ideal. GiziGo merekomendasikan surplus kalori bertahap agar berat badan naik dengan aman.',
        calorieAdjustmentLabel: '+$minSurplus s.d +$maxSurplus kcal',
      );
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      final isSedentaryOrLight = activityLevel == ActivityLevel.sedentary ||
          activityLevel == ActivityLevel.lightlyActive;
      if (isSedentaryOrLight) {
        return const GoalRecommendation(
          recommendedGoal: FitnessGoal.maintain,
          title: 'Maintain',
          reason: 'Berat badan Anda sudah berada di rentang ideal. Fokus utama adalah menjaga konsistensi kalori, aktivitas, dan kebiasaan sehat.',
          calorieAdjustmentLabel: '±0 kcal (Sesuai TDEE)',
        );
      } else {
        return const GoalRecommendation(
          recommendedGoal: FitnessGoal.leanBody,
          title: 'Lean Body',
          reason: 'Berat badan Anda ideal dan aktivitas cukup baik. GiziGo merekomendasikan Lean Body untuk membentuk tubuh lebih atletis dengan defisit ringan.',
          calorieAdjustmentLabel: '-200 s.d -300 kcal',
        );
      }
    } else if (bmi >= 25.0 && bmi < 30.0) {
      final isEndomorph = somatotype == Somatotype.endomorph;
      final minDeficit = isEndomorph ? 330 : 300;
      final maxDeficit = isEndomorph ? 550 : 500;
      return GoalRecommendation(
        recommendedGoal: FitnessGoal.cutting,
        title: 'Cutting',
        reason: 'Berat badan Anda berada di atas rentang ideal. GiziGo merekomendasikan defisit kalori bertahap untuk menurunkan lemak tubuh secara aman.',
        calorieAdjustmentLabel: '-$minDeficit s.d -$maxDeficit kcal',
      );
    } else {
      // bmi >= 30.0 (Obese)
      return const GoalRecommendation(
        recommendedGoal: FitnessGoal.cutting,
        title: 'Cutting',
        reason: 'BMI Anda masuk kategori obesitas. GiziGo merekomendasikan defisit kalori bertahap, aktivitas ringan yang konsisten, dan pendekatan yang aman.',
        calorieAdjustmentLabel: '-300 s.d -500 kcal',
        disclaimer: 'Jika memiliki kondisi kesehatan khusus, konsultasikan dengan tenaga medis sebelum memulai program.',
        isMedicalDisclaimerRequired: true,
      );
    }
  }
}
