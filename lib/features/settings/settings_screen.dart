import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:flutter_tasks/constants/utils/extensions.dart';
import '../../constants/theme/theme_provider..dart';
import 'theme_selector.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themePreferences = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.settingsTitle,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Section
          Text(
            AppConstants.themeSelection,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),

          // Theme Mode Selection
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appearance',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildThemeModeTile(
                    context,
                    title: AppConstants.systemDefault,
                    mode: ThemeMode.system,
                    currentMode: themePreferences.themeMode,
                    onTap: () => themeNotifier.setThemeMode(ThemeMode.system),
                  ),
                  _buildDivider(),
                  _buildThemeModeTile(
                    context,
                    title: AppConstants.lightMode,
                    mode: ThemeMode.light,
                    currentMode: themePreferences.themeMode,
                    onTap: () => themeNotifier.setThemeMode(ThemeMode.light),
                  ),
                  _buildDivider(),
                  _buildThemeModeTile(
                    context,
                    title: AppConstants.darkMode,
                    mode: ThemeMode.dark,
                    currentMode: themePreferences.themeMode,
                    onTap: () => themeNotifier.setThemeMode(ThemeMode.dark),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Color Selection
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppConstants.chooseColor,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ThemeSelector(
                    selectedColor: themePreferences.seedColorValue,
                    onColorSelected: (colorValue) =>
                        themeNotifier.setSeedColor(colorValue),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // App Info
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'App Information',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.info_outline,
                        color: context.colorScheme.outline),
                    title: Text('Version', style: context.textTheme.bodyMedium),
                    trailing: Text('1.0.0',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.outline,
                        )),
                  ),
                  _buildDivider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.phone_android,
                        color: context.colorScheme.outline),
                    title: Text('Build Number',
                        style: context.textTheme.bodyMedium),
                    trailing: Text('1001',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.outline,
                        )),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeModeTile(
    BuildContext context, {
    required String title,
    required ThemeMode mode,
    required ThemeMode currentMode,
    required VoidCallback onTap,
  }) {
    final isSelected = mode == currentMode;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        _getThemeModeIcon(mode),
        color: isSelected
            ? context.colorScheme.primary
            : context.colorScheme.outline,
      ),
      title: Text(
        title,
        style: context.textTheme.bodyMedium?.copyWith(
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.onSurface,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check, color: context.colorScheme.primary)
          : null,
      onTap: onTap,
    );
  }

  IconData _getThemeModeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return Icons.phone_iphone;
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
    }
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Divider(height: 1),
    );
  }
}
