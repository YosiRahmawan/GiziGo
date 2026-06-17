import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../onboarding/providers/onboarding_provider.dart';
import '../../data/food_database.dart';
import '../providers/nutrition_provider.dart';

class AddFoodScreen extends ConsumerStatefulWidget {
  final MealType? initialMealType;
  final double? prefilledCalories;
  final String? prefilledFoodName;

  const AddFoodScreen({
    super.key,
    this.initialMealType,
    this.prefilledCalories,
    this.prefilledFoodName,
  });

  @override
  ConsumerState<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends ConsumerState<AddFoodScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late MealType _selectedMealType;
  final _nameController = TextEditingController();
  final _portionController = TextEditingController(text: '1 porsi');
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController(text: '0');
  final _carbsController = TextEditingController(text: '0');
  final _fatController = TextEditingController(text: '0');

  String? _selectedImagePath;
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _selectedMealType = widget.initialMealType ?? _getDefaultMealType();

    if (widget.prefilledFoodName != null) {
      _nameController.text = widget.prefilledFoodName!;
    }
    if (widget.prefilledCalories != null) {
      _caloriesController.text = widget.prefilledCalories!.toStringAsFixed(0);
    }

    _caloriesController.addListener(_onCalorieChanged);
  }

  void _onCalorieChanged() {
    setState(() {}); // Trigger rebuild to update calorie balance preview card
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

  @override
  void dispose() {
    _caloriesController.removeListener(_onCalorieChanged);
    _nameController.dispose();
    _portionController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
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

  IconData _getMealTypeIcon(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return Icons.light_mode_rounded;
      case MealType.lunch:
        return Icons.wb_sunny_rounded;
      case MealType.dinner:
        return Icons.nights_stay_rounded;
      case MealType.snack:
        return Icons.cookie_rounded;
    }
  }

  void _simulatePhotoUpload() {
    setState(() {
      _selectedImagePath = 'assets/image/menu/granola_bar.jpg';
    });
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
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _removePhoto() {
    setState(() {
      _selectedImagePath = null;
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final calories = double.tryParse(_caloriesController.text) ?? 0.0;
      final protein = double.tryParse(_proteinController.text) ?? 0.0;
      final carbs = double.tryParse(_carbsController.text) ?? 0.0;
      final fat = double.tryParse(_fatController.text) ?? 0.0;

      ref.read(nutritionProvider.notifier).addFoodEntry(
        name: _nameController.text.trim(),
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
        portionLabel: _portionController.text.trim(),
        mealType: _selectedMealType,
        imagePath: _selectedImagePath,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🎉 ${_nameController.text} berhasil ditambahkan!'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
        ),
      );

      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingProvider);
    final nutritionState = ref.watch(nutritionProvider);

    final double targetCalorie = onboardingState.adjustedCalorieTarget;
    final double currentRemaining = nutritionState.getRemainingCalories(targetCalorie);
    
    final enteredCalorie = double.tryParse(_caloriesController.text) ?? 0.0;
    final double remainingAfter = currentRemaining - enteredCalorie;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Tambah Makanan',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Photo Upload Area ──
                Text(
                  'Foto Makanan',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                
                GestureDetector(
                  onTap: _selectedImagePath == null ? _simulatePhotoUpload : null,
                  child: Container(
                    width: double.infinity,
                    height: 160,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _selectedImagePath == null ? AppColors.border : AppColors.primary.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.01),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: _selectedImagePath != null
                          ? Stack(
                              fit: StackFit.expand,
                              children: [
                                _selectedImagePath!.startsWith('assets/')
                                    ? Image.asset(
                                        _selectedImagePath!,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.file(
                                        File(_selectedImagePath!),
                                        fit: BoxFit.cover,
                                      ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.black.withValues(alpha: 0.1),
                                        Colors.black.withValues(alpha: 0.6),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 12,
                                  bottom: 12,
                                  child: ElevatedButton.icon(
                                    onPressed: _removePhoto,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.error,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    icon: const Icon(Icons.delete_rounded, size: 16),
                                    label: Text(
                                      'Hapus Foto',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.add_a_photo_rounded,
                                    color: AppColors.primary,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Unggah Foto Makanan',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Opsional. Ketuk untuk menyimulasikan foto.',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Meal Type selector label
                Text(
                  'Sesi Makan',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),

                // Meal Type selector chips
                Row(
                  children: MealType.values.map((type) {
                    final isSelected = _selectedMealType == type;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: InkWell(
                          onTap: () => setState(() => _selectedMealType = type),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? AppColors.primary : AppColors.border,
                                width: 1.5,
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  _getMealTypeIcon(type),
                                  color: isSelected ? Colors.white : AppColors.textSecondary,
                                  size: 18,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _getMealTypeLabel(type),
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                    color: isSelected ? Colors.white : AppColors.textSecondary,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Food details card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: Column(
                    children: [
                      // Food Name
                      AppTextField(
                        label: 'Nama Makanan',
                        hint: 'Contoh: Nasi Goreng Ayam',
                        controller: _nameController,
                        prefixIcon: Icons.restaurant_rounded,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Harap masukkan nama makanan';
                          }
                          return null;
                        },
                        onChanged: (val) {
                          setState(() {
                            _showSuggestions = val.isNotEmpty;
                          });
                        },
                      ),

                      // ── Suggestions / Autocomplete List ──
                      if (_showSuggestions) ...[
                        Builder(
                          builder: (context) {
                            final query = _nameController.text;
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
                                            _nameController.text = item.name;
                                            _caloriesController.text = item.calories.toStringAsFixed(0);
                                            _selectedImagePath = item.imageAsset;
                                            _proteinController.text = item.protein.toStringAsFixed(0);
                                            _carbsController.text = item.carbs.toStringAsFixed(0);
                                            _fatController.text = item.fat.toStringAsFixed(0);
                                            _portionController.text = item.portionLabel;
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

                      const SizedBox(height: 16),

                      // Portion and Calories Row
                      Row(
                        children: [
                          Expanded(
                            child: AppTextField(
                              label: 'Porsi',
                              hint: 'Contoh: 1 porsi, 200g',
                              controller: _portionController,
                              prefixIcon: Icons.scale_rounded,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Harap masukkan porsi';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: AppTextField(
                              label: 'Kalori (kcal)',
                              hint: 'Contoh: 350',
                              controller: _caloriesController,
                              prefixIcon: Icons.local_fire_department_rounded,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Harap masukkan kalori';
                                }
                                final val = double.tryParse(value);
                                if (val == null) {
                                  return 'Harap masukkan angka';
                                }
                                if (val <= 0) {
                                  return 'Harap masukkan angka > 0';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Macronutrients section
                Text(
                  'Makronutrisi (Opsional)',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      // Protein
                      Expanded(
                        child: AppTextField(
                          label: 'Protein (g)',
                          hint: '0',
                          controller: _proteinController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Carbs
                      Expanded(
                        child: AppTextField(
                          label: 'Karbo (g)',
                          hint: '0',
                          controller: _carbsController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Fat
                      Expanded(
                        child: AppTextField(
                          label: 'Lemak (g)',
                          hint: '0',
                          controller: _fatController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Calorie Balance Preview Card ──
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: remainingAfter >= 0
                        ? AppColors.primary.withValues(alpha: 0.05)
                        : AppColors.error.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: remainingAfter >= 0
                          ? AppColors.primary.withValues(alpha: 0.15)
                          : AppColors.error.withValues(alpha: 0.15),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            color: remainingAfter >= 0 ? AppColors.primary : AppColors.error,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Prediksi Kuota Kalori',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: remainingAfter >= 0 ? AppColors.primary : AppColors.error,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        enteredCalorie > 0
                            ? (remainingAfter >= 0
                                ? 'Sisa setelah ditambahkan: ${remainingAfter.toStringAsFixed(0)} kcal'
                                : 'Sisa setelah ditambahkan: ${remainingAfter.toStringAsFixed(0)} kcal (${remainingAfter.abs().toStringAsFixed(0)} kcal melewati target)')
                            : 'Sisa target kalori saat ini: ${currentRemaining.toStringAsFixed(0)} kcal',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: remainingAfter >= 0 ? AppColors.textPrimary : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Submit button
                AppButton.primary(
                  text: 'Simpan Makanan',
                  icon: Icons.check_circle_outline_rounded,
                  onPressed: _submitForm,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
