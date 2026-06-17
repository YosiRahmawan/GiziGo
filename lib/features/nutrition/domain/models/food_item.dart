class FoodItem {
  final String id;
  final String name;
  final double calories;
  final double protein; // g
  final double carbs; // g
  final double fat; // g
  final String portionLabel;
  final String? imageAsset;

  const FoodItem({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.portionLabel,
    this.imageAsset,
  });
}
