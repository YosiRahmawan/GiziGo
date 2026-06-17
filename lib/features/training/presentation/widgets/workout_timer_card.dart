import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class WorkoutTimerCard extends StatelessWidget {
  final bool isResting;
  final int elapsedSeconds;
  final int restRemainingSeconds;

  const WorkoutTimerCard({
    super.key,
    required this.isResting,
    required this.elapsedSeconds,
    required this.restRemainingSeconds,
  });

  String _formatDuration(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final activeSeconds = isResting ? restRemainingSeconds : elapsedSeconds;
    final modeLabel = isResting ? 'ISTIRAHAT' : 'LATIHAN';
    final themeColor = isResting ? AppColors.limeDark : AppColors.primary;

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Mode Indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: themeColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isResting ? Icons.self_improvement_rounded : Icons.fitness_center_rounded,
                  color: themeColor,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  modeLabel,
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w800,
                    color: themeColor,
                    fontSize: 11,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Timer Display
          Text(
            _formatDuration(activeSeconds),
            style: GoogleFonts.outfit(
              fontSize: 64,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
              letterSpacing: -1.0,
            ),
          ),
        ],
      ),
    );
  }
}
