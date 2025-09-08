import 'package:flutter/material.dart';
import 'package:flutter_tasks/data%20model/theme_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  Future<ThemePreferences> getThemePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final themeModeIndex = prefs.getInt('themeMode') ?? ThemeMode.system.index;
    final seedColorValue = prefs.getInt('seedColorValue') ?? 0xFF6750A4;

    return ThemePreferences(
      themeMode: ThemeMode.values[themeModeIndex],
      seedColorValue: seedColorValue,
    );
  }

  Future<void> saveThemePreferences(ThemePreferences preferences) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', preferences.themeMode.index);
    await prefs.setInt('seedColorValue', preferences.seedColorValue);
  }
}
