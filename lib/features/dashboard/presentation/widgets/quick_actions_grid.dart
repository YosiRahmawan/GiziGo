import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class QuickActionsGrid extends StatelessWidget {
  final VoidCallback onLogMakanTap;
  final VoidCallback onLogOlahragaTap;

  const QuickActionsGrid({
    super.key,
    required this.onLogMakanTap,
    required this.onLogOlahragaTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Log Makan Card
        Expanded(
          child: _QuickActionCard(
            title: 'Log Makan',
            subtitle: 'Tambah kalori masuk',
            icon: Icons.restaurant_menu_rounded,
            iconColor: AppColors.primary,
            iconBackgroundColor: const Color(0xFFEAF8D8),
            onTap: () {
              // TODO: Navigate to AddFoodScreen when implemented.
              onLogMakanTap();
            },
          ),
        ),
        const SizedBox(width: 16),
        // Log Olahraga Card
        Expanded(
          child: _QuickActionCard(
            title: 'Log Olahraga',
            subtitle: 'Catat kalori keluar',
            icon: Icons.fitness_center_rounded,
            iconColor: AppColors.limeDark,
            iconBackgroundColor: const Color(0xFFFEFEE2).withValues(alpha: 0.8),
            onTap: () {
              // TODO: Navigate to LogWorkoutScreen when implemented.
              onLogOlahragaTap();
            },
          ),
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.border,
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon frame
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textTertiary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
