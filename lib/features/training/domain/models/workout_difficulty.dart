import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

enum WorkoutDifficulty {
  pemula,
  menengah,
  lanjutan;

  String get displayName {
    switch (this) {
      case WorkoutDifficulty.pemula:
        return 'Pemula';
      case WorkoutDifficulty.menengah:
        return 'Menengah';
      case WorkoutDifficulty.lanjutan:
        return 'Lanjutan';
    }
  }

  Color get color {
    switch (this) {
      case WorkoutDifficulty.pemula:
        return AppColors.success;
      case WorkoutDifficulty.menengah:
        return AppColors.warning;
      case WorkoutDifficulty.lanjutan:
        return AppColors.error;
    }
  }
}
