class AppAssets {
  AppAssets._();

  // ── Migo Character Evolution Assets ──
  static const String migoEgg = 'assets/image/Kar_Migo/evo_egg.png';
  static const String migoWelcome = 'assets/image/Kar_Migo/evo_welcome.png';
  static const String migoProcessing = 'assets/image/Kar_Migo/evo_processing.png';
  static const String migoThinking = 'assets/image/Kar_Migo/migo_lv1_thinking.png';
  static const String migoSuccess = 'assets/image/Kar_Migo/evo_success.png';
  static const String migoLevel1 = 'assets/image/Kar_Migo/evo_lv1.png';
  static const String migoLevelUp = 'assets/image/Kar_Migo/evo_levelup.png';
  static const String migoLevel6 = 'assets/image/Kar_Migo/evo_lv6.png';
  static const String migoLevel31 = 'assets/image/Kar_Migo/evo_lv31.png';
  static const String migoLevel50 = 'assets/image/Kar_Migo/evo_lv50.png';
  static const String migoProgressCelebration = 'assets/image/Kar_Migo/migo_lv1_progress_celebration.png';
  static const String migoStartWorkout = 'assets/image/Kar_Migo/migo_lv1_start_workout.png';
  static const String migoTiredButProud = 'assets/image/Kar_Migo/migo_lv1_tired_but_proud.png';

  // ── Somatotype / Body Types ──
  static const String ectomorph = 'assets/image/tipetubuh/ectomorph_char.png';
  static const String endomorph = 'assets/image/tipetubuh/endomorph_char.png';
  static const String mesomorph = 'assets/image/tipetubuh/mesomorph_char.png';

  // ── Food Menu Items ──
  static const String almondNuts = 'assets/image/menu/almond_nuts.jpg';
  static const String apple = 'assets/image/menu/apple.jpg';
  static const String banana = 'assets/image/menu/banana.jpg';
  static const String boiledEgg = 'assets/image/menu/boiled_egg.jpg';
  static const String boiledPotato = 'assets/image/menu/boiled_potato.jpg';
  static const String broccoliFlorets = 'assets/image/menu/broccoli_florets.jpg';
  static const String carrots = 'assets/image/menu/carrots.jpg';
  static const String chickenBreast = 'assets/image/menu/chicken_breast.jpg';
  static const String fullCreamMilk = 'assets/image/menu/full_cream_milk.jpg';
  static const String granolaBar = 'assets/image/menu/granola_bar.jpg';
  static const String oatmealBowl = 'assets/image/menu/oatmeal_bowl.jpg';
  static const String orangeFruit = 'assets/image/menu/orange_fruit.jpg';
  static const String proteinShake = 'assets/image/menu/protein_shake.jpg';
  static const String spinachLeaves = 'assets/image/menu/spinach_leaves.jpg';
  static const String sweetPotato = 'assets/image/menu/sweet_potato.jpg';
  static const String tempeh = 'assets/image/menu/tempeh.jpg';
  static const String tofu = 'assets/image/menu/tofu.jpg';
  static const String tunaFish = 'assets/image/menu/tuna_fish.jpg';
  static const String whiteRice = 'assets/image/menu/white_rice.jpg';
  static const String wholeWheatBread = 'assets/image/menu/whole_wheat_bread.jpg';

  /// Maps a food item name to its corresponding asset path.
  static String getFoodImage(String foodName) {
    final name = foodName.toLowerCase();
    if (name.contains('oatmeal')) return oatmealBowl;
    if (name.contains('pisang') || name.contains('banana')) return banana;
    if (name.contains('telur') || name.contains('egg')) return boiledEgg;
    if (name.contains('ayam') || name.contains('chicken') || name.contains('panggang')) return chickenBreast;
    if (name.contains('nasi putih') || name.contains('rice')) return whiteRice;
    if (name.contains('buncis') || name.contains('spinach') || name.contains('bayam')) return spinachLeaves;
    if (name.contains('brokoli') || name.contains('broccoli') || name.contains('sayur')) return broccoliFlorets;
    if (name.contains('ikan') || name.contains('tuna') || name.contains('fish')) return tunaFish;
    if (name.contains('yogurt') || name.contains('milk') || name.contains('susu')) return fullCreamMilk;
    if (name.contains('toast') || name.contains('roti') || name.contains('bread')) return wholeWheatBread;
    if (name.contains('shake') || name.contains('protein')) return proteinShake;
    if (name.contains('tempe')) return tempeh;
    if (name.contains('tahu') || name.contains('tofu')) return tofu;
    if (name.contains('apel') || name.contains('apple')) return apple;
    if (name.contains('almond') || name.contains('nuts') || name.contains('kacang')) return almondNuts;
    if (name.contains('kentang') || name.contains('potato')) return boiledPotato;
    if (name.contains('wortel') || name.contains('carrot')) return carrots;
    if (name.contains('ubi') || name.contains('sweet potato')) return sweetPotato;
    if (name.contains('granola')) return granolaBar;
    if (name.contains('jeruk') || name.contains('orange')) return orangeFruit;

    // Fallback default
    return whiteRice;
  }

  /// Maps Migo level and mood to its corresponding asset path.
  static String getMigoImage(int level) {
    if (level < 2) return migoEgg;
    if (level >= 2 && level < 6) return migoLevel1;
    if (level >= 6 && level < 31) return migoLevel6;
    if (level >= 31 && level < 50) return migoLevel31;
    return migoLevel50;
  }
}
