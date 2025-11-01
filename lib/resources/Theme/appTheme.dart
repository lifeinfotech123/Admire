
import 'package:flutter/material.dart';
import '../color.dart';




class AppThemes {
  static final ThemeData lightTheme = ThemeData(

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightPrimary,
      elevation: 2,
      iconTheme: IconThemeData(color: AppColors.lightIcon),
      titleTextStyle: TextStyle(
        color: AppColors.lightText,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),


    brightness: Brightness.light,
    primaryColor: AppColors.lightPrimary,

    scaffoldBackgroundColor: AppColors.lightBackground,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.lightText),
      bodyMedium: TextStyle(color: AppColors.lightText),
    ),
    cardColor: AppColors.lightCard,
    iconTheme: const IconThemeData(color: AppColors.lightIcon),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.cyan, // Correct usage
      foregroundColor: Colors.cyan, // Text/icon color
    ),
  );

  static final ThemeData darkTheme = ThemeData(

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightPrimary,
      elevation: 2,
      iconTheme: IconThemeData(color: AppColors.lightIcon),
      titleTextStyle: TextStyle(
        color: AppColors.lightText,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    brightness: Brightness.dark,
    primaryColor: AppColors.darkPrimary,
    scaffoldBackgroundColor: AppColors.darkBackground,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.darkText),
      bodyMedium: TextStyle(color: AppColors.darkText),
    ),
    cardColor: AppColors.darkCard,
    iconTheme: const IconThemeData(color: AppColors.darkIcon),
  );
}

