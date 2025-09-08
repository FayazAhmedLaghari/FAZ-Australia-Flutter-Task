import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tasks/constants/theme/app_theme.dart';
import 'package:flutter_tasks/data%20model/local_storage/shared_prefs.dart';
import 'package:flutter_tasks/data%20model/theme_preferences.dart';
import '../theme/theme_manager.dart';

class ThemeNotifier extends StateNotifier<ThemePreferences> {
  final SharedPrefs _sharedPrefs;

  ThemeNotifier(this._sharedPrefs) : super(ThemePreferences.defaults()) {
    loadPreferences();
  }

  Future<void> loadPreferences() async {
    final preferences = await _sharedPrefs.getThemePreferences();
    state = preferences;
    _applyTheme(preferences);
  }

  Future<void> updateTheme(ThemePreferences preferences) async {
    state = preferences;
    _applyTheme(preferences);
    await _sharedPrefs.saveThemePreferences(preferences);
  }

  void _applyTheme(ThemePreferences preferences) {
    ThemeManager.updateTheme(
      preferences.themeMode,
      AppTheme.getSeedColor(preferences.seedColorValue),
    );
  }

  Future<void> toggleThemeMode() async {
    final newThemeMode =
        state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    await updateTheme(state.copyWith(themeMode: newThemeMode));
  }

  Future<void> setSeedColor(int colorValue) async {
    await updateTheme(state.copyWith(seedColorValue: colorValue));
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await updateTheme(state.copyWith(themeMode: themeMode));
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemePreferences>(
  (ref) {
    final sharedPrefs = SharedPrefs();
    return ThemeNotifier(sharedPrefs);
  },
);
