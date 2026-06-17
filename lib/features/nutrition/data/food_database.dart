import '../../../core/constants/app_assets.dart';
import '../domain/models/food_item.dart';

class FoodDatabase {
  FoodDatabase._();

  static final List<FoodItem> items = [
    FoodItem(
      id: 'oatmeal_banana',
      name: 'Oatmeal Banana',
      calories: 290,
      protein: 10,
      carbs: 54,
      fat: 4,
      portionLabel: '1 mangkok',
      imageAsset: AppAssets.oatmealBowl,
    ),
    FoodItem(
      id: 'telur_rebus',
      name: 'Telur Rebus',
      calories: 150,
      protein: 12,
      carbs: 1,
      fat: 10,
      portionLabel: '2 butir',
      imageAsset: AppAssets.boiledEgg,
    ),
    FoodItem(
      id: 'ayam_panggang',
      name: 'Ayam Panggang',
      calories: 220,
      protein: 30,
      carbs: 0,
      fat: 8,
      portionLabel: '1 potong dada',
      imageAsset: AppAssets.chickenBreast,
    ),
    FoodItem(
      id: 'nasi_putih',
      name: 'Nasi Putih',
      calories: 200,
      protein: 4,
      carbs: 44,
      fat: 0.5,
      portionLabel: '1 piring',
      imageAsset: AppAssets.whiteRice,
    ),
    FoodItem(
      id: 'tumis_buncis',
      name: 'Tumis Buncis',
      calories: 80,
      protein: 2,
      carbs: 10,
      fat: 4,
      portionLabel: '1 porsi',
      imageAsset: AppAssets.spinachLeaves,
    ),
    FoodItem(
      id: 'ikan_bakar',
      name: 'Ikan Bakar',
      calories: 180,
      protein: 24,
      carbs: 0,
      fat: 6,
      portionLabel: '1 porsi',
      imageAsset: AppAssets.tunaFish,
    ),
    FoodItem(
      id: 'pisang',
      name: 'Pisang',
      calories: 105,
      protein: 1.3,
      carbs: 27,
      fat: 0.3,
      portionLabel: '1 buah',
      imageAsset: AppAssets.banana,
    ),
    FoodItem(
      id: 'chicken_rice_bowl',
      name: 'Chicken Rice Bowl',
      calories: 520,
      protein: 38,
      carbs: 62,
      fat: 12,
      portionLabel: '1 mangkok',
      imageAsset: AppAssets.chickenBreast,
    ),
    FoodItem(
      id: 'greek_yogurt',
      name: 'Greek Yogurt',
      calories: 150,
      protein: 15,
      carbs: 8,
      fat: 2,
      portionLabel: '1 cup',
      imageAsset: AppAssets.fullCreamMilk,
    ),
    FoodItem(
      id: 'egg_toast',
      name: 'Egg Toast',
      calories: 320,
      protein: 14,
      carbs: 24,
      fat: 10,
      portionLabel: '1 porsi',
      imageAsset: AppAssets.wholeWheatBread,
    ),
  ];

  static List<FoodItem> search(String query) {
    if (query.trim().isEmpty) return [];
    
    final normalized = query.trim().toLowerCase();

    // Direct mapping aliases
    String searchKey = normalized;
    if (normalized == 'ayam') searchKey = 'ayam panggang';
    if (normalized == 'nasi') searchKey = 'nasi putih';
    if (normalized == 'telur') searchKey = 'telur rebus';
    if (normalized == 'oatmeal') searchKey = 'oatmeal banana';
    if (normalized == 'pisang') searchKey = 'pisang';
    if (normalized == 'ikan') searchKey = 'ikan bakar';

    return items
        .where((item) =>
            item.name.toLowerCase().contains(searchKey) ||
            item.name.toLowerCase().contains(normalized))
        .take(5)
        .toList();
  }
}
