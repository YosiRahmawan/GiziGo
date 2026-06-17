import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Dot indicator for onboarding/welcome slides.
class AppProgressDots extends StatelessWidget {
  final int total;
  final int current;
  final Color activeColor;
  final Color inactiveColor;

  const AppProgressDots({
    super.key,
    required this.total,
    required this.current,
    this.activeColor = AppColors.lime,
    this.inactiveColor = AppColors.border,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final isActive = index == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? activeColor : inactiveColor,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
