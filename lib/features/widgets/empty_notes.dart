import 'package:flutter/material.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:flutter_tasks/constants/utils/extensions.dart';

class EmptyNotes extends StatelessWidget {
  final VoidCallback? onAddNote;

  const EmptyNotes({super.key, this.onAddNote});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lightbulb_outline_rounded,
            size: 96,
            color: context.colorScheme.outline.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            AppConstants.noNotesTitle,
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            AppConstants.noNotesSubtitle,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          if (onAddNote != null)
            FilledButton(
              onPressed: onAddNote,
              child: const Text('Create Note'),
            ),
        ],
      ),
    );
  }
}
