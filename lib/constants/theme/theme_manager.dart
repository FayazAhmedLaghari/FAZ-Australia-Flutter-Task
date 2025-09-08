import 'package:flutter/material.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'app_theme.dart';

class ThemeManager {
  static ThemeMode themeMode = ThemeMode.system;
  static Color seedColor =
      AppTheme.getSeedColor(AppConstants.presetColors[0]['color']);

  static ThemeData get light => AppTheme.lightTheme(seedColor);
  static ThemeData get dark => AppTheme.darkTheme(seedColor);

  static void updateTheme(ThemeMode newThemeMode, Color newSeedColor) {
    themeMode = newThemeMode;
    seedColor = newSeedColor;
  }

  static ThemeData getCurrentTheme(Brightness platformBrightness) {
    if (themeMode == ThemeMode.system) {
      return platformBrightness == Brightness.dark ? dark : light;
    }
    return themeMode == ThemeMode.dark ? dark : light;
  }
}
