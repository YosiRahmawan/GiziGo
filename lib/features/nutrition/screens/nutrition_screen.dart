import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_asset_image.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/macro_bar.dart';
import '../../../core/widgets/app_section_header.dart';
import '../../onboarding/providers/onboarding_provider.dart';
import '../widgets/meal_card.dart';
import '../presentation/providers/nutrition_provider.dart';

class NutritionScreen extends ConsumerWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Nutrition',
          style: AppTextStyles.displayLarge.copyWith(fontSize: 22),
        ),
      ),
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: AppSpacing.page,
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                SizedBox(height: AppSpacing.xs),
                Text('Pantau asupan harianmu', style: AppTextStyles.h1),
                SizedBox(height: AppSpacing.xs),
                _NutritionCalorieSummaryCard(),
                SizedBox(height: AppSpacing.md),
                _CalorieCalculatorEntryCard(),
                SizedBox(height: AppSpacing.md),
                _NutritionMacroSummaryCard(),
                SizedBox(height: AppSpacing.lg),
                AppSectionHeader(title: 'Sesi Makan'),
                SizedBox(height: AppSpacing.md),
                _NutritionMealCard(
                  title: 'Sarapan',
                  icon: '🌅',
                  mealType: MealType.breakfast,
                ),
                SizedBox(height: AppSpacing.md),
                _NutritionMealCard(
                  title: 'Makan Siang',
                  icon: '☀️',
                  mealType: MealType.lunch,
                ),
                SizedBox(height: AppSpacing.md),
                _NutritionMealCard(
                  title: 'Makan Malam',
                  icon: '🌙',
                  mealType: MealType.dinner,
                ),
                SizedBox(height: AppSpacing.md),
                _NutritionMealCard(
                  title: 'Snack',
                  icon: '🍪',
                  mealType: MealType.snack,
                ),
                SizedBox(height: AppSpacing.lg),
                AppSectionHeader(title: 'Rekomendasi Hari Ini'),
                SizedBox(height: AppSpacing.md),
                _FoodRecommendationsSection(),
                SizedBox(height: AppSpacing.xxl),
                _AddFoodButton(),
                SizedBox(height: AppSpacing.xl),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════
// SCALED WIDGETS FOR OPTIMAL REBUILDS
// ══════════════════════════════════════════════

class _NutritionCalorieSummaryCard extends ConsumerWidget {
  const _NutritionCalorieSummaryCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetCalorie = ref.watch(onboardingProvider.select((s) => s.adjustedCalorieTarget));
    final consumedCalorie = ref.watch(nutritionProvider.select((s) => s.consumedCalories));
    final burnedCalorie = ref.watch(nutritionProvider.select((s) => s.burnedCalories));
    final remainingCalorie = targetCalorie - consumedCalorie + burnedCalorie;
    final progressVal = targetCalorie > 0 ? (consumedCalorie / targetCalorie).clamp(0.0, 1.0) : 0.0;

    return AppCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Target Harian', style: AppTextStyles.caption),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        targetCalorie.toStringAsFixed(0),
                        style: AppTextStyles.statMedium.copyWith(color: AppColors.primary),
                      ),
                      const SizedBox(width: 4),
                      Text('kcal', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(remainingCalorie < 0 ? 'Melewati Target' : 'Sisa Kuota', style: AppTextStyles.caption),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        remainingCalorie.abs().toStringAsFixed(0),
                        style: AppTextStyles.statMedium.copyWith(
                          color: remainingCalorie < 0 ? AppColors.error : AppColors.limeDark,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text('kcal', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.round),
            child: LinearProgressIndicator(
              value: progressVal,
              minHeight: 12,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(
                remainingCalorie < 0 ? AppColors.error : AppColors.lime,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _MiniIndicator(label: 'Dikonsumsi', val: '${consumedCalorie.toStringAsFixed(0)} kcal', color: AppColors.primary),
              _MiniIndicator(label: 'Terbakar', val: '${burnedCalorie.toStringAsFixed(0)} kcal', color: AppColors.info),
            ],
          ),
        ],
      ),
    );
  }
}

class _CalorieCalculatorEntryCard extends ConsumerWidget {
  const _CalorieCalculatorEntryCard();

  Widget _buildMiniPill({
    required String label,
    required String val,
    bool highlight = false,
    Color? highlightColor,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: highlight ? (highlightColor ?? AppColors.primary) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: highlight ? (highlightColor ?? AppColors.primary) : AppColors.border,
            ),
          ),
          child: Text(
            val,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: highlight ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bmr = ref.watch(onboardingProvider.select((s) => s.bmr));
    final tdee = ref.watch(onboardingProvider.select((s) => s.tdee));
    final targetCalorie = ref.watch(onboardingProvider.select((s) => s.adjustedCalorieTarget));
    final consumedCalorie = ref.watch(nutritionProvider.select((s) => s.consumedCalories));
    final burnedCalorie = ref.watch(nutritionProvider.select((s) => s.burnedCalories));
    final remainingCalorie = targetCalorie - consumedCalorie + burnedCalorie;

    return AppCard(
      gradient: const LinearGradient(
        colors: [
          Color(0xFFF1FBE7),
          Color(0xFFE8F5E9),
        ],
      ),
      child: InkWell(
        onTap: () => context.push('/nutrition/calorie-calculator'),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.calculate_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kalkulator Kalori',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Hitung kebutuhan kalori, sisa kuota, dan target harianmu.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: AppColors.border, height: 1),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildMiniPill(label: 'BMR', val: '${bmr.toStringAsFixed(0)} kcal'),
                _buildMiniPill(label: 'TDEE', val: '${tdee.toStringAsFixed(0)} kcal'),
                _buildMiniPill(label: 'Target', val: '${targetCalorie.toStringAsFixed(0)} kcal'),
                _buildMiniPill(
                  label: remainingCalorie < 0 ? 'Melewati' : 'Sisa',
                  val: '${remainingCalorie.toStringAsFixed(0)} kcal',
                  highlight: true,
                  highlightColor: remainingCalorie < 0 ? AppColors.error : AppColors.primary,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Buka Kalkulator',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.primary,
                  size: 14,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NutritionMacroSummaryCard extends ConsumerWidget {
  const _NutritionMacroSummaryCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetCalorie = ref.watch(onboardingProvider.select((s) => s.adjustedCalorieTarget));
    final weight = ref.watch(onboardingProvider.select((s) => s.weight));
    final proteinCurrent = ref.watch(nutritionProvider.select((s) => s.totalProtein));
    final carbsCurrent = ref.watch(nutritionProvider.select((s) => s.totalCarbs));
    final fatCurrent = ref.watch(nutritionProvider.select((s) => s.totalFat));

    final double proteinTarget = weight > 0 ? weight * 2.0 : 120.0;
    final double fatTarget = (targetCalorie * 0.25) / 9.0;
    final double carbsTarget = (targetCalorie - (proteinTarget * 4.0) - (fatTarget * 9.0)) / 4.0;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Makronutrisi Harian', style: AppTextStyles.h3),
          const SizedBox(height: AppSpacing.md),
          AppMacroBar(
            label: 'Protein',
            current: proteinCurrent,
            target: proteinTarget,
            color: const Color(0xFFF97316),
          ),
          const SizedBox(height: AppSpacing.md),
          AppMacroBar(
            label: 'Karbohidrat',
            current: carbsCurrent,
            target: carbsTarget,
            color: AppColors.info,
          ),
          const SizedBox(height: AppSpacing.md),
          AppMacroBar(
            label: 'Lemak',
            current: fatCurrent,
            target: fatTarget,
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}

class _NutritionMealCard extends ConsumerWidget {
  final String title;
  final String icon;
  final MealType mealType;

  const _NutritionMealCard({
    required this.title,
    required this.icon,
    required this.mealType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalCalories = ref.watch(nutritionProvider.select((s) => s.getMealCalories(mealType).toInt()));
    final entries = ref.watch(nutritionProvider.select((s) => s.getEntriesByMeal(mealType)));

    final items = entries.map((e) => MealItemData(
      name: e.name, 
      portion: e.portionLabel, 
      calories: e.calories.toInt(),
      imagePath: e.imagePath,
    )).toList();

    return MealCard(
      title: title,
      icon: icon,
      totalCalories: totalCalories,
      items: items,
      onAddPressed: () => context.push('/nutrition/add-food', extra: {'mealType': mealType}),
    );
  }
}

class _FoodRecommendationsSection extends StatelessWidget {
  const _FoodRecommendationsSection();

  @override
  Widget build(BuildContext context) {
    final recommendations = const [
      _FoodRecommendItem(
        name: 'Oatmeal Banana',
        desc: 'Tinggi serat & energi instan',
        cal: 290,
        macroText: 'P: 10g • K: 54g • L: 4g',
        emoji: '🥣',
      ),
      _FoodRecommendItem(
        name: 'Chicken Rice Bowl',
        desc: 'Ideal untuk makan siang berprotein',
        cal: 520,
        macroText: 'P: 38g • K: 62g • L: 12g',
        emoji: '🍛',
      ),
      _FoodRecommendItem(
        name: 'Greek Yogurt',
        desc: 'Snack rendah kalori, tinggi protein',
        cal: 150,
        macroText: 'P: 15g • K: 8g • L: 2g',
        emoji: '🥛',
      ),
      _FoodRecommendItem(
        name: 'Egg Toast',
        desc: 'Sarapan praktis padat nutrisi',
        cal: 320,
        macroText: 'P: 14g • K: 24g • L: 10g',
        emoji: '🍞',
      ),
    ];

    return SizedBox(
      height: 155,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: recommendations.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (context, index) {
          final rec = recommendations[index];
          return Container(
            width: 160,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: AppAssetImage(
                    assetPath: AppAssets.getFoodImage(rec.name),
                    height: 75,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  rec.name,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${rec.cal} kcal',
                      style: AppTextStyles.caption.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      rec.macroText.split(' • ').first,
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AddFoodButton extends StatelessWidget {
  const _AddFoodButton();

  @override
  Widget build(BuildContext context) {
    return AppButton.primary(
      text: 'Tambah Makanan',
      icon: Icons.add_rounded,
      onPressed: () => context.push('/nutrition/add-food'),
    );
  }
}

// ══════════════════════════════════════════════
// HELPERS
// ══════════════════════════════════════════════

class _MiniIndicator extends StatelessWidget {
  final String label;
  final String val;
  final Color color;

  const _MiniIndicator({
    required this.label,
    required this.val,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.caption.copyWith(fontSize: 10)),
            Text(
              val,
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FoodRecommendItem {
  final String name;
  final String desc;
  final int cal;
  final String macroText;
  final String emoji;

  const _FoodRecommendItem({
    required this.name,
    required this.desc,
    required this.cal,
    required this.macroText,
    required this.emoji,
  });
}
