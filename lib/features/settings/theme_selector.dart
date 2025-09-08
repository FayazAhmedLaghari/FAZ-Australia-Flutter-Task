import 'package:flutter/material.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:flutter_tasks/constants/utils/extensions.dart';

class ThemeSelector extends StatelessWidget {
  final int selectedColor;
  final Function(int) onColorSelected;

  const ThemeSelector({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: AppConstants.presetColors.map((colorData) {
        final colorValue = colorData['color'] as int;
        final colorName = colorData['name'] as String;
        final color = Color(colorValue);
        final isSelected = selectedColor == colorValue;

        return GestureDetector(
          onTap: () => onColorSelected(colorValue),
          child: Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: isSelected
                      ? Border.all(
                          color: context.colorScheme.primary,
                          width: 3,
                        )
                      : Border.all(
                          color: context.colorScheme.outline.withOpacity(0.3),
                          width: 2,
                        ),
                ),
                child: isSelected
                    ? Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 24,
                      )
                    : null,
              ),
              const SizedBox(height: 8),
              Text(
                colorName,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
