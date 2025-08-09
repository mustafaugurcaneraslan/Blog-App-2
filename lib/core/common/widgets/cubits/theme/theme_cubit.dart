// lib/core/common/widgets/cubits/theme/theme_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const String _themeModeKey = 'theme_mode';

  ThemeCubit() : super(ThemeMode.dark) {
    _loadTheme();
  }

  // Uygulama açıldığında kayıtlı temayı yükleyen metot
  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool(_themeModeKey) ?? true;
    emit(isDarkMode ? ThemeMode.dark : ThemeMode.light);
  }

  // Temayı değiştiren ve kaydeden metot
  void toggleTheme() async {
    final newThemeMode = state == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    emit(newThemeMode);

    // Yeni tema modunu kaydet
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeModeKey, newThemeMode == ThemeMode.dark);
  }
}
