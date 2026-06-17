import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../onboarding/providers/onboarding_provider.dart';
import '../../domain/models/food_item.dart';
import '../../data/food_database.dart';
import '../providers/nutrition_provider.dart';

class CalorieCalculatorScreen extends ConsumerStatefulWidget {
  const CalorieCalculatorScreen({super.key});

  @override
  ConsumerState<CalorieCalculatorScreen> createState() => _CalorieCalculatorScreenState();
}

class _CalorieCalculatorScreenState extends ConsumerState<CalorieCalculatorScreen> {
  final _simCaloriesController = TextEditingController();
  final _simNameController = TextEditingController();
  late MealType _simMealType;
  String? _simImagePath;
  bool _showSuggestions = false;
  double _simProtein = 0.0;
  double _simCarbs = 0.0;
  double _simFat = 0.0;
  String _simPortionLabel = '1 porsi';

  @override
  void initState() {
    super.initState();
    _simMealType = _getDefaultMealType();
    _simCaloriesController.addListener(_onSimChanged);
    _simNameController.addListener(_onSimChanged);
  }

  void _onSimChanged() {
    setState(() {}); // Rebuild to update simulation result in real-time
  }

  MealType _getDefaultMealType() {
    final hour = DateTime.now().hour;
    if (hour >= 4 && hour < 11) {
      return MealType.breakfast;
    } else if (hour >= 11 && hour < 16) {
      return MealType.lunch;
    } else if (hour >= 16 && hour < 21) {
      return MealType.dinner;
    } else {
      return MealType.snack;
    }
  }

  void _toggleSimPhotoUpload() {
    setState(() {
      if (_simImagePath == null) {
        _simImagePath = 'assets/image/menu/granola_bar.jpg';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Simulasi: Foto makanan berhasil diunggah!'),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.primary,
            duration: const Duration(seconds: 1),
          ),
        );
      } else {
        _simImagePath = null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.info_outline_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Simulasi: Foto makanan dihapus!'),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.textSecondary,
            duration: const Duration(seconds: 1),
          ),
        );
      }
    });
  }

  void _submitSimulationLog() {
    final calories = double.tryParse(_simCaloriesController.text) ?? 0.0;
    if (calories <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap masukkan jumlah kalori yang valid (> 0)'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final name = _simNameController.text.trim().isEmpty ? 'Makanan simulasi' : _simNameController.text.trim();

    // Scale macros if calories changed from database item baseline
    double protein = _simProtein;
    double carbs = _simCarbs;
    double fat = _simFat;

    // Find if selected item baseline exists
    final matchedItem = FoodDatabase.items.firstWhere(
      (i) => i.name.toLowerCase() == name.toLowerCase(),
      orElse: () => const FoodItem(id: '', name: '', calories: 0, protein: 0, carbs: 0, fat: 0, portionLabel: ''),
    );

    if (matchedItem.calories > 0) {
      final ratio = calories / matchedItem.calories;
      protein = matchedItem.protein * ratio;
      carbs = matchedItem.carbs * ratio;
      fat = matchedItem.fat * ratio;
    } else {
      // Fallback simple macros mapping if custom food
      protein = calories * 0.05;
      carbs = calories * 0.12;
      fat = calories * 0.03;
    }

    ref.read(nutritionProvider.notifier).addFoodEntry(
      name: name,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      portionLabel: _simPortionLabel,
      mealType: _simMealType,
      imagePath: _simImagePath,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎉 $name berhasil ditambahkan ke sesi ${_getMealTypeLabel(_simMealType)}!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primary,
      ),
    );

    // Clear simulation inputs
    setState(() {
      _simCaloriesController.clear();
      _simNameController.clear();
      _simImagePath = null;
      _showSuggestions = false;
      _simProtein = 0.0;
      _simCarbs = 0.0;
      _simFat = 0.0;
      _simPortionLabel = '1 porsi';
    });
  }

  String _getMealTypeLabel(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return 'Sarapan';
      case MealType.lunch:
        return 'Makan Siang';
      case MealType.dinner:
        return 'Makan Malam';
      case MealType.snack:
        return 'Snack';
    }
  }

  @override
  void dispose() {
    _simCaloriesController.removeListener(_onSimChanged);
    _simNameController.removeListener(_onSimChanged);
    _simCaloriesController.dispose();
    _simNameController.dispose();
    super.dispose();
  }

  String _getGenderText(Gender gender) {
    return gender == Gender.male ? 'Laki-laki' : 'Perempuan';
  }

  String _getGoalText(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.bulking:
        return 'Bulking';
      case FitnessGoal.cutting:
        return 'Cutting';
      case FitnessGoal.maintain:
        return 'Maintain';
      case FitnessGoal.leanBody:
        return 'Lean Body';
    }
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingProvider);
    final nutritionState = ref.watch(nutritionProvider);

    final bmi = onboardingState.bmi;
    final bmiCategory = onboardingState.bmiCategoryIndonesian;
    final bmr = onboardingState.bmr;
    final tdee = onboardingState.tdee;
    final targetCalorie = onboardingState.adjustedCalorieTarget;
    final consumedCalorie = nutritionState.consumedCalories;
    final burnedCalorie = nutritionState.burnedCalories;
    final remainingCalorie = nutritionState.getRemainingCalories(targetCalorie);

    final simCalories = double.tryParse(_simCaloriesController.text) ?? 0.0;
    final remainingAfterSim = remainingCalorie - simCalories;

    final isOverLimit = remainingCalorie < 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Kalkulator Kalori',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header Section ──
              Text(
                'Kalkulator Kalori',
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Simulasikan asupan dan sisa target harianmu.',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),

              // ── Main Summary Card (Hero Section) ──
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: isOverLimit
                      ? const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFFEF2F2), // Soft red light
                            Color(0xFFFEE2E2), // Soft pink light
                          ],
                        )
                      : const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFF1FBE7), // Soft lime light
                            Color(0xFFE8F5E9), // Soft mint light
                          ],
                        ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isOverLimit
                        ? AppColors.error.withValues(alpha: 0.15)
                        : AppColors.primary.withValues(alpha: 0.12),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isOverLimit
                          ? AppColors.error.withValues(alpha: 0.05)
                          : AppColors.primary.withValues(alpha: 0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      remainingCalorie.abs().toStringAsFixed(0),
                      style: GoogleFonts.outfit(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: isOverLimit ? AppColors.error : AppColors.primaryDark,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isOverLimit ? 'kcal melewati target' : 'kcal sisa kuota hari ini',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isOverLimit ? AppColors.error : AppColors.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Divider(color: Colors.black12, height: 1),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildMiniStat(label: 'Target', value: targetCalorie.toStringAsFixed(0)),
                        Text('-', style: GoogleFonts.outfit(fontSize: 18, color: AppColors.textTertiary)),
                        _buildMiniStat(label: 'Dikonsumsi', value: consumedCalorie.toStringAsFixed(0)),
                        Text('+', style: GoogleFonts.outfit(fontSize: 18, color: AppColors.textTertiary)),
                        _buildMiniStat(label: 'Terbakar', value: burnedCalorie.toStringAsFixed(0)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── Quick Simulation Card ──
              Text(
                'Simulasi Tambah Makanan',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: AppTextField(
                            label: 'Kalori (kcal)',
                            hint: '300',
                            controller: _simCaloriesController,
                            keyboardType: TextInputType.number,
                            prefixIcon: Icons.local_fire_department_rounded,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 3,
                          child: AppTextField(
                            label: 'Nama Makanan (Opsional)',
                            hint: 'Roti Gandum',
                            controller: _simNameController,
                            prefixIcon: Icons.restaurant_rounded,
                            onChanged: (val) {
                              setState(() {
                                _showSuggestions = val.isNotEmpty;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    
                    // ── Suggestions / Autocomplete List ──
                    if (_showSuggestions) ...[
                      Builder(
                        builder: (context) {
                          final query = _simNameController.text;
                          final suggestions = FoodDatabase.search(query);

                          if (suggestions.isNotEmpty) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Container(
                                constraints: const BoxConstraints(maxHeight: 180),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.border),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  physics: const ClampingScrollPhysics(),
                                  padding: EdgeInsets.zero,
                                  itemCount: suggestions.length,
                                  separatorBuilder: (context, index) => const Divider(height: 1, color: AppColors.border),
                                  itemBuilder: (context, index) {
                                    final item = suggestions[index];
                                    return ListTile(
                                      dense: true,
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                      leading: ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: item.imageAsset != null
                                            ? Image.asset(item.imageAsset!, width: 36, height: 36, fit: BoxFit.cover)
                                            : Container(
                                                width: 36,
                                                height: 36,
                                                color: AppColors.background,
                                                child: const Icon(Icons.restaurant_rounded, size: 18, color: AppColors.textTertiary),
                                              ),
                                      ),
                                      title: Text(
                                        item.name,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      subtitle: Text(
                                        '${item.portionLabel} • P: ${item.protein.toStringAsFixed(0)}g K: ${item.carbs.toStringAsFixed(0)}g L: ${item.fat.toStringAsFixed(0)}g',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 10,
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                      trailing: Text(
                                        '${item.calories.toStringAsFixed(0)} kcal',
                                        style: GoogleFonts.outfit(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                      onTap: () {
                                        setState(() {
                                          _simNameController.text = item.name;
                                          _simCaloriesController.text = item.calories.toStringAsFixed(0);
                                          _simImagePath = item.imageAsset;
                                          _simProtein = item.protein;
                                          _simCarbs = item.carbs;
                                          _simFat = item.fat;
                                          _simPortionLabel = item.portionLabel;
                                          _showSuggestions = false;
                                        });
                                        FocusScope.of(context).unfocus();
                                      },
                                    );
                                  },
                                ),
                              ),
                            );
                          } else if (query.trim().isNotEmpty) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Text(
                                  'Makanan belum ada. Tambahkan manual.',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],

                    const SizedBox(height: 12),
                    Text(
                      'Sesi Makan',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: MealType.values.map((type) {
                        final isSelected = _simMealType == type;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: InkWell(
                              onTap: () => setState(() => _simMealType = type),
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 6),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primary : AppColors.background,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isSelected ? AppColors.primary : AppColors.border,
                                  ),
                                ),
                                child: Text(
                                  _getMealTypeLabel(type),
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 9,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                    color: isSelected ? Colors.white : AppColors.textSecondary,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    if (simCalories > 0 || _simNameController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        'Live Preview Makanan',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                // Left: 56x56 rounded image placeholder
                                GestureDetector(
                                  onTap: _toggleSimPhotoUpload,
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        width: 56,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          color: AppColors.surface,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(
                                            color: _simImagePath == null ? AppColors.border : AppColors.primary,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: _simImagePath != null
                                              ? Image.asset(
                                                  _simImagePath!,
                                                  fit: BoxFit.cover,
                                                )
                                              : const Icon(
                                                  Icons.restaurant_rounded,
                                                  color: AppColors.textTertiary,
                                                  size: 24,
                                                ),
                                        ),
                                      ),
                                      Positioned(
                                        right: -4,
                                        bottom: -4,
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: _simImagePath == null ? AppColors.primary : AppColors.error,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            _simImagePath == null ? Icons.add_rounded : Icons.close_rounded,
                                            color: Colors.white,
                                            size: 10,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // Center: details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _simNameController.text.trim().isEmpty
                                            ? 'Makanan simulasi'
                                            : _simNameController.text.trim(),
                                        style: GoogleFonts.outfit(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        _simPortionLabel,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 11,
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // Right: calories
                                Text(
                                  '${simCalories.toStringAsFixed(0)} kcal',
                                  style: GoogleFonts.outfit(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Divider(color: AppColors.border, height: 1),
                            const SizedBox(height: 8),
                            // Below: remaining quota preview
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  remainingAfterSim >= 0 ? 'Sisa setelah ditambahkan:' : 'Melewati target:',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  remainingAfterSim >= 0
                                      ? '${remainingAfterSim.toStringAsFixed(0)} kcal'
                                      : '${remainingAfterSim.abs().toStringAsFixed(0)} kcal',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: remainingAfterSim >= 0 ? AppColors.primary : AppColors.error,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Bottom: button
                            AppButton.primary(
                              text: 'Tambah ke Log Makan',
                              icon: Icons.add_rounded,
                              onPressed: _submitSimulationLog,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── Body Analysis Compact Card (Bento Stats) ──
              Text(
                'Analisis Tubuh & Fisik',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              AppCard(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildCompactStat(
                      label: 'BMI',
                      value: bmi.toStringAsFixed(1),
                      subtitle: bmiCategory,
                      color: bmi < 18.5
                          ? Colors.orange
                          : (bmi < 25 ? AppColors.primary : Colors.red),
                    ),
                    const VerticalDivider(color: Colors.black12, width: 1, thickness: 1),
                    _buildCompactStat(
                      label: 'BMR',
                      value: bmr.toStringAsFixed(0),
                      subtitle: 'kcal/hari',
                      color: AppColors.info,
                    ),
                    const VerticalDivider(color: Colors.black12, width: 1, thickness: 1),
                    _buildCompactStat(
                      label: 'TDEE',
                      value: tdee.toStringAsFixed(0),
                      subtitle: 'kcal/hari',
                      color: AppColors.limeDark,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Data Profile Row Card
              AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    _buildDataRow(
                      icon: Icons.face_rounded,
                      label: 'Profil Fisik',
                      value: '${_getGenderText(onboardingState.gender)} • ${onboardingState.age} thn • ${onboardingState.height.toStringAsFixed(0)}cm/${onboardingState.weight.toStringAsFixed(0)}kg',
                    ),
                    const Divider(color: AppColors.border, height: 16),
                    _buildDataRow(
                      icon: Icons.emoji_events_rounded,
                      label: 'Target Program',
                      value: '${_getGoalText(onboardingState.goal)} (TDEE ${onboardingState.goal == FitnessGoal.bulking ? '+500' : onboardingState.goal == FitnessGoal.cutting ? '-500' : onboardingState.goal == FitnessGoal.leanBody ? '-200' : '±0'} kcal)',
                      valueColor: AppColors.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── Collapsible Cara Perhitungan ──
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  title: Text(
                    'Cara Perhitungan Formula',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: const EdgeInsets.only(bottom: 12),
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFormulaItem(
                            title: 'BMI (Body Mass Index)',
                            formula: 'Berat (kg) / Tinggi² (m)',
                            desc: 'Mengukur proporsi berat badan terhadap tinggi badan untuk mengelompokkan status gizi.',
                          ),
                          const Divider(color: AppColors.border, height: 24),
                          _buildFormulaItem(
                            title: 'BMR (Basal Metabolic Rate)',
                            formula: onboardingState.gender == Gender.male
                                ? '10 * Berat + 6.25 * Tinggi - 5 * Umur + 5'
                                : '10 * Berat + 6.25 * Tinggi - 5 * Umur - 161',
                            desc: 'Dihitung menggunakan rumus Mifflin-St Jeor yang presisi untuk kebutuhan energi organ vital.',
                          ),
                          const Divider(color: AppColors.border, height: 24),
                          _buildFormulaItem(
                            title: 'TDEE (Total Daily Energy)',
                            formula: 'BMR * Pengali Aktivitas',
                            desc: 'Ditentukan oleh tingkat keaktifan harian Anda (sedentary hingga sangat aktif).',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // ── Medical Disclaimer ──
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline_rounded, color: Colors.amber, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Rekomendasi ini bersifat panduan umum, bukan pengganti saran medis. Silakan konsultasikan dengan dokter atau ahli gizi berlisensi untuk kebutuhan khusus Anda.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Colors.amber.shade900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompactStat({
    required String label,
    required String value,
    required String subtitle,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.textTertiary,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDataRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textTertiary, size: 18),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildMiniStat({
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildFormulaItem({
    required String title,
    required String formula,
    required String desc,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            formula,
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          desc,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
