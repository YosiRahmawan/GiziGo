import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_assets.dart';
import '../../domain/models/meal_type.dart';
import '../../domain/models/food_entry.dart';
import '../../domain/services/calorie_balance_calculator.dart';

export '../../domain/models/meal_type.dart';
export '../../domain/models/food_entry.dart';

class NutritionState {
  final List<FoodEntry> foodEntries;
  final double burnedCalories;

  const NutritionState({
    this.foodEntries = const [],
    this.burnedCalories = 320.0,
  });

  NutritionState copyWith({
    List<FoodEntry>? foodEntries,
    double? burnedCalories,
  }) {
    return NutritionState(
      foodEntries: foodEntries ?? this.foodEntries,
      burnedCalories: burnedCalories ?? this.burnedCalories,
    );
  }

  // Calculated totals
  double get consumedCalories {
    return foodEntries.fold(0.0, (sum, entry) => sum + entry.calories);
  }

  double get totalProtein {
    return foodEntries.fold(0.0, (sum, entry) => sum + entry.protein);
  }

  double get totalCarbs {
    return foodEntries.fold(0.0, (sum, entry) => sum + entry.carbs);
  }

  double get totalFat {
    return foodEntries.fold(0.0, (sum, entry) => sum + entry.fat);
  }

  double getRemainingCalories(double targetCalories) {
    final summary = CalorieBalanceCalculator.calculate(
      targetCalories: targetCalories,
      consumedCalories: consumedCalories,
      burnedCalories: burnedCalories,
    );
    return summary.remainingCalories;
  }

  List<FoodEntry> getEntriesByMeal(MealType type) {
    return foodEntries.where((e) => e.mealType == type).toList();
  }

  double getMealCalories(MealType type) {
    return getEntriesByMeal(type).fold(0.0, (sum, entry) => sum + entry.calories);
  }
}

class NutritionNotifier extends Notifier<NutritionState> {
  @override
  NutritionState build() {
    return _initDummyEntries();
  }

  NutritionState _initDummyEntries() {
    final now = DateTime.now();
    final dummyEntries = [
      // Breakfast (450 kcal total)
      FoodEntry(
        id: '1',
        name: 'Oatmeal Banana',
        calories: 290,
        protein: 10,
        carbs: 54,
        fat: 4,
        portionLabel: '1 porsi (200g)',
        mealType: MealType.breakfast,
        createdAt: now,
        imagePath: AppAssets.oatmealBowl,
      ),
      FoodEntry(
        id: '2',
        name: 'Telur Rebus',
        calories: 160,
        protein: 14,
        carbs: 1,
        fat: 11,
        portionLabel: '2 butir',
        mealType: MealType.breakfast,
        createdAt: now,
        imagePath: AppAssets.boiledEgg,
      ),
      // Lunch (620 kcal total)
      FoodEntry(
        id: '3',
        name: 'Ayam Panggang',
        calories: 220,
        protein: 30,
        carbs: 0,
        fat: 10,
        portionLabel: '1 potong (150g)',
        mealType: MealType.lunch,
        createdAt: now,
        imagePath: AppAssets.chickenBreast,
      ),
      FoodEntry(
        id: '4',
        name: 'Nasi Putih',
        calories: 195,
        protein: 4,
        carbs: 43,
        fat: 0.5,
        portionLabel: '1.5 porsi (150g)',
        mealType: MealType.lunch,
        createdAt: now,
        imagePath: AppAssets.whiteRice,
      ),
      FoodEntry(
        id: '5',
        name: 'Tumis Buncis',
        calories: 205,
        protein: 3,
        carbs: 15,
        fat: 14,
        portionLabel: '1 porsi (100g)',
        mealType: MealType.lunch,
        createdAt: now,
        imagePath: AppAssets.spinachLeaves,
      ),
      // Dinner (380 kcal total)
      FoodEntry(
        id: '6',
        name: 'Ikan Bakar',
        calories: 230,
        protein: 24,
        carbs: 0,
        fat: 14,
        portionLabel: '1 porsi (120g)',
        mealType: MealType.dinner,
        createdAt: now,
        imagePath: AppAssets.tunaFish,
      ),
      FoodEntry(
        id: '7',
        name: 'Pisang',
        calories: 150,
        protein: 2,
        carbs: 38,
        fat: 0.5,
        portionLabel: '1 buah',
        mealType: MealType.dinner,
        createdAt: now,
        imagePath: AppAssets.banana,
      ),
    ];

    return NutritionState(foodEntries: dummyEntries);
  }

  void addFoodEntry({
    required String name,
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
    required String portionLabel,
    required MealType mealType,
    String? imagePath,
  }) {
    final newEntry = FoodEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      portionLabel: portionLabel,
      mealType: mealType,
      createdAt: DateTime.now(),
      imagePath: imagePath,
    );

    state = state.copyWith(
      foodEntries: [...state.foodEntries, newEntry],
    );
  }

  void removeFoodEntry(String id) {
    state = state.copyWith(
      foodEntries: state.foodEntries.where((e) => e.id != id).toList(),
    );
  }

  void addBurnedCalories(double calories) {
    state = state.copyWith(
      burnedCalories: state.burnedCalories + calories,
    );
  }
}

final nutritionProvider = NotifierProvider<NutritionNotifier, NutritionState>(NutritionNotifier.new);
