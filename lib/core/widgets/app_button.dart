import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

/// Reusable button with primary, secondary, and ghost variants.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final _AppButtonVariant _variant;
  final IconData? icon;
  final bool isLoading;

  const AppButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
  }) : _variant = _AppButtonVariant.primary;

  const AppButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
  }) : _variant = _AppButtonVariant.secondary;

  const AppButton.ghost({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
  }) : _variant = _AppButtonVariant.ghost;

  @override
  Widget build(BuildContext context) {
    final child = isLoading
        ? const SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(text),
              if (icon != null) ...[
                const SizedBox(width: AppSpacing.xs),
                Icon(icon, size: 20),
              ],
            ],
          );

    switch (_variant) {
      case _AppButtonVariant.primary:
        return SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            child: child,
          ),
        );
      case _AppButtonVariant.secondary:
        return SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            child: child,
          ),
        );
      case _AppButtonVariant.ghost:
        return SizedBox(
          width: double.infinity,
          height: 52,
          child: TextButton(
            onPressed: isLoading ? null : onPressed,
            child: child,
          ),
        );
    }
  }
}

enum _AppButtonVariant { primary, secondary, ghost }
