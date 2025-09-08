import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tasks/constants/theme/theme_provider..dart';
import 'package:flutter_tasks/data%20model/theme_preferences.dart';

class SettingsViewModel {
  final Ref ref;

  SettingsViewModel(this.ref);

  ThemePreferences get themePreferences => ref.read(themeProvider);

  Future<void> toggleThemeMode() async {
    await ref.read(themeProvider.notifier).toggleThemeMode();
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await ref.read(themeProvider.notifier).setThemeMode(themeMode);
  }

  Future<void> setSeedColor(int colorValue) async {
    await ref.read(themeProvider.notifier).setSeedColor(colorValue);
  }
}
