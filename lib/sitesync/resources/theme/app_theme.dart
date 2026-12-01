import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    // Use Material Design 3
    useMaterial3: true,

    // Default screen background
    scaffoldBackgroundColor: AppColors.background,

    // Application color scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
    ),

    // AppBar appearance
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    // Text appearance
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: AppColors.text,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: AppColors.secondaryText,
        fontSize: 14,
      ),
      titleLarge: TextStyle(
        color: AppColors.text,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}