import 'package:flutter/material.dart';

/// GiziGo Design System — Color Palette
///
/// Based on Google Stitch design reference.
/// Primary button uses deep green (#3F7D00), lime (#84CC16) as accent.
class AppColors {
  AppColors._();

  // ── Background & Surface ──
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);

  // ── Primary (Deep Green — buttons, CTA) ──
  static const Color primary = Color(0xFF3F7D00);
  static const Color primaryDark = Color(0xFF2D5A00);

  // ── Lime Accent (badges, progress, highlights) ──
  static const Color lime = Color(0xFF84CC16);
  static const Color limeDark = Color(0xFF65A30D);
  static const Color limeLight = Color(0xFFF7FEE7);

  // ── Text ──
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);

  // ── Border & Divider ──
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // ── Semantic ──
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFFACC15);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ── Gradients ──
  static const LinearGradient greenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFA7D87E), Color(0xFF84CC16)],
  );

  static const LinearGradient softGreenGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE8F5D8), Color(0xFFC5E8A0)],
  );
}
