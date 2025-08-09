// lib/core/theme/theme.dart
import 'package:blog_app/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static OutlineInputBorder _border([Color color = AppPallete.borderColor]) =>
      OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 3),
        borderRadius: BorderRadius.circular(10),
      );

  static OutlineInputBorder _lightBorder([
    Color color = AppPallete.lightBorderColor,
  ]) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: 3),
    borderRadius: BorderRadius.circular(10),
  );

  // Koyu tema
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppPallete.backgroundColor,
      titleTextStyle: TextStyle(
        fontFamily: 'Roboto', // Veya istediğin başka bir font
        fontSize: 23,
        color: AppPallete.whiteColor,
      ),
    ),
    chipTheme: const ChipThemeData(
      color: WidgetStatePropertyAll(AppPallete.backgroundColor),
      side: BorderSide(color: AppPallete.borderColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(27),
      border: _border(),
      enabledBorder: _border(),
      focusedBorder: _border(AppPallete.gradient3),
      errorBorder: _border(AppPallete.errorColor),
    ),
  );

  // Yeni eklenen açık tema
  static final lightThemeMode = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppPallete.lightBackgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppPallete.lightBackgroundColor,
      iconTheme: IconThemeData(color: AppPallete.lightTextColor),
      titleTextStyle: TextStyle(
        fontFamily: 'Roboto', // Veya istediğin başka bir font
        fontSize: 23,
        color: AppPallete.lightTextColor,
      ),
    ),
    chipTheme: const ChipThemeData(
      color: WidgetStatePropertyAll(AppPallete.lightBackgroundColor),
      side: BorderSide(color: AppPallete.lightBorderColor),
      labelStyle: TextStyle(color: AppPallete.lightTextColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(27),
      labelStyle: const TextStyle(color: AppPallete.lightTextColor),
      border: _lightBorder(),
      enabledBorder: _lightBorder(),
      focusedBorder: _lightBorder(AppPallete.lightGradient3),
      errorBorder: _lightBorder(AppPallete.errorColor),
    ),
  );
}
