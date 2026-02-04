import 'package:flutter/material.dart';
import 'app_colors.dart';

class CandlelightTheme {
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.candleBackground,
    primaryColor: AppColors.rust,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.candleBackground,
      elevation: 0,
      foregroundColor: AppColors.candleText,
    ),
    textTheme: const TextTheme(),
  );
}
