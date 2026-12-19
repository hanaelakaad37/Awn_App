import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_colors/app_colors.dart';

class AppThemeManager {
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Alexandria',
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.primary,

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),

    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Alexandria',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),

      headlineSmall: TextStyle(
        fontFamily: 'Alexandria',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),

      titleLarge: TextStyle(
        fontFamily: 'Alexandria',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),

      titleMedium: TextStyle(
        fontFamily: 'Alexandria',
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),

      bodyLarge: TextStyle(
        fontFamily: 'Alexandria',
        fontSize: 16,
        fontWeight: FontWeight.w300,
        color: AppColors.textPrimary,
      ),

      bodySmall: TextStyle(
        fontFamily: 'Alexandria',
        fontSize: 14,
        fontWeight: FontWeight.w300,
        color: AppColors.textPrimary,
      ),
    ),
  );
}