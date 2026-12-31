import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get terang => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.hijau),
        scaffoldBackgroundColor: Colors.white,
      );
}