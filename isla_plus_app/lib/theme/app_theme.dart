import 'package:flutter/material.dart';

class AppColors {
  static const tq = Color(0xFF00C9B8);
  static const coral = Color(0xFFFF6B4A);
  static const gold = Color(0xFFE8A020);
  static const dark = Color(0xFF0D1F2D);
  static const ocean = Color(0xFF006B8F);
  static const green = Color(0xFF6DD98A);
}

class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.tq,
          secondary: AppColors.coral,
          surface: AppColors.dark,
        ),
        useMaterial3: true,
      );
}