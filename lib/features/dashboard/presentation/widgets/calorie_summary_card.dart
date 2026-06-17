import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class CalorieSummaryCard extends StatelessWidget {
  final double targetCalorie;
  final double consumedCalorie;
  final double burnedCalorie;

  const CalorieSummaryCard({
    super.key,
    required this.targetCalorie,
    required this.consumedCalorie,
    required this.burnedCalorie,
  });

  @override
  Widget build(BuildContext context) {
    final double remainingCalorie = (targetCalorie - consumedCalorie + burnedCalorie).clamp(0.0, double.infinity);
    final double progressPercent = targetCalorie > 0
        ? (consumedCalorie / targetCalorie).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF1FBE7), // Soft lime light
            Color(0xFFE8F5E9), // Soft mint light
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.12),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kalori Hari Ini',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Sisa Kalori Hari Ini',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.bolt_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Circular progress display
          Center(
            child: SizedBox(
              width: 160,
              height: 160,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Outer soft ring shadow/glow
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.8),
                          blurRadius: 20,
                          spreadRadius: -2,
                        ),
                      ],
                    ),
                  ),
                  CircularProgressIndicator(
                    value: progressPercent,
                    strokeWidth: 12,
                    strokeCap: StrokeCap.round,
                    backgroundColor: Colors.white.withValues(alpha: 0.6),
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          remainingCalorie.toStringAsFixed(0),
                          style: GoogleFonts.outfit(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: AppColors.primaryDark,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'kcal sisa',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textSecondary,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Calorie breakdown Chips
          Row(
            children: [
              Expanded(
                child: _CalorieChip(
                  label: 'Target',
                  value: targetCalorie.toStringAsFixed(0),
                  backgroundColor: Colors.white,
                  textColor: AppColors.textPrimary,
                  icon: Icons.track_changes_rounded,
                  iconColor: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _CalorieChip(
                  label: 'Masuk',
                  value: consumedCalorie.toStringAsFixed(0),
                  backgroundColor: Color(0xFFEAF8D8),
                  textColor: AppColors.primary,
                  icon: Icons.login_rounded,
                  iconColor: AppColors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _CalorieChip(
                  label: 'Keluar',
                  value: burnedCalorie.toStringAsFixed(0),
                  backgroundColor: Color(0xFFE0F2FE),
                  textColor: AppColors.info,
                  icon: Icons.logout_rounded,
                  iconColor: AppColors.info,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CalorieChip extends StatelessWidget {
  final String label;
  final String value;
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;
  final Color iconColor;

  const _CalorieChip({
    required this.label,
    required this.value,
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 16),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
