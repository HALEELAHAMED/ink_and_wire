import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.paperBeige,
    primaryColor: AppColors.inkBrown,
    textTheme: const TextTheme(),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.paperBeige,
      elevation: 0,
      foregroundColor: AppColors.inkBrown,
    ),
  );
}
