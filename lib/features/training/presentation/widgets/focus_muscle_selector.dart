import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/models/muscle_focus.dart';

class FocusMuscleSelector extends StatelessWidget {
  final MuscleFocus selectedFocus;
  final ValueChanged<MuscleFocus> onFocusChanged;

  const FocusMuscleSelector({
    super.key,
    required this.selectedFocus,
    required this.onFocusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pilih Fokus Otot',
          style: AppTextStyles.h3,
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: MuscleFocus.values.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final focus = MuscleFocus.values[index];
              final isSelected = selectedFocus == focus;

              return ChoiceChip(
                label: Text(
                  focus.displayName,
                  style: AppTextStyles.caption.copyWith(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    onFocusChanged(focus);
                  }
                },
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surface,
                checkmarkColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                  side: BorderSide(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
