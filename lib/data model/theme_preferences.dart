import 'package:flutter/material.dart';

class ThemePreferences {
  final ThemeMode themeMode;
  final int seedColorValue;

  const ThemePreferences({
    required this.themeMode,
    required this.seedColorValue,
  });

  factory ThemePreferences.defaults() {
    return const ThemePreferences(
      themeMode: ThemeMode.system,
      seedColorValue: 0xFF6750A4, // Purple
    );
  }

  ThemePreferences copyWith({
    ThemeMode? themeMode,
    int? seedColorValue,
  }) {
    return ThemePreferences(
      themeMode: themeMode ?? this.themeMode,
      seedColorValue: seedColorValue ?? this.seedColorValue,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'themeMode': themeMode.index,
      'seedColorValue': seedColorValue,
    };
  }

  factory ThemePreferences.fromMap(Map<String, dynamic> map) {
    return ThemePreferences(
      themeMode: ThemeMode.values[map['themeMode']],
      seedColorValue: map['seedColorValue'],
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ThemePreferences &&
        other.themeMode == themeMode &&
        other.seedColorValue == seedColorValue;
  }

  @override
  int get hashCode => themeMode.hashCode ^ seedColorValue.hashCode;
}
