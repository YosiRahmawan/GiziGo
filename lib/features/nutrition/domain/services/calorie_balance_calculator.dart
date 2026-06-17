import '../models/calorie_summary.dart';

class CalorieBalanceCalculator {
  CalorieBalanceCalculator._();

  /// Calculates the calorie balance summary.
  /// Does NOT clamp remainingCalories to 0, allowing negative/over-limit representation.
  static CalorieSummary calculate({
    required double targetCalories,
    required double consumedCalories,
    required double burnedCalories,
  }) {
    final remaining = targetCalories - consumedCalories + burnedCalories;
    return CalorieSummary(
      targetCalories: targetCalories,
      consumedCalories: consumedCalories,
      burnedCalories: burnedCalories,
      remainingCalories: remaining,
    );
  }
}
