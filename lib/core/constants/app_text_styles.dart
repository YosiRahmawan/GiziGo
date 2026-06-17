import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// GiziGo Design System — Typography (Inter via Google Fonts)
class AppTextStyles {
  AppTextStyles._();

  // ── Display (Logo, hero numbers) ──
  static TextStyle displayLarge = GoogleFonts.inter(
    fontSize: 40.0,
    fontWeight: FontWeight.w800,
    color: AppColors.primary,
    letterSpacing: -1.0,
    height: 1.1,
  );

  // ── Headings ──
  static TextStyle h1 = GoogleFonts.inter(
    fontSize: 28.0,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle h2 = GoogleFonts.inter(
    fontSize: 22.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  static TextStyle h3 = GoogleFonts.inter(
    fontSize: 18.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  // ── Body ──
  static TextStyle body = GoogleFonts.inter(
    fontSize: 16.0,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyMedium = GoogleFonts.inter(
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodySmall = GoogleFonts.inter(
    fontSize: 14.0,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // ── Caption & Label ──
  static TextStyle caption = GoogleFonts.inter(
    fontSize: 12.0,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    height: 1.3,
  );

  static TextStyle label = GoogleFonts.inter(
    fontSize: 14.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  // ── Button ──
  static TextStyle button = GoogleFonts.inter(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    height: 1.25,
  );

  // ── Stat / Number ──
  static TextStyle statLarge = GoogleFonts.inter(
    fontSize: 32.0,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.1,
  );

  static TextStyle statMedium = GoogleFonts.inter(
    fontSize: 24.0,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.1,
  );
}
