import 'meal_type.dart';

class FoodEntry {
  final String id;
  final String name;
  final double calories;
  final double protein; // g
  final double carbs; // g
  final double fat; // g
  final String portionLabel;
  final MealType mealType;
  final DateTime createdAt;
  final String? imagePath;

  const FoodEntry({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.portionLabel,
    required this.mealType,
    required this.createdAt,
    this.imagePath,
  });

  FoodEntry copyWith({
    String? id,
    String? name,
    double? calories,
    double? protein,
    double? carbs,
    double? fat,
    String? portionLabel,
    MealType? mealType,
    DateTime? createdAt,
    String? imagePath,
  }) {
    return FoodEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      portionLabel: portionLabel ?? this.portionLabel,
      mealType: mealType ?? this.mealType,
      createdAt: createdAt ?? this.createdAt,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
