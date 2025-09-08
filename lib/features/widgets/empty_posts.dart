import 'package:flutter/material.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:flutter_tasks/constants/utils/extensions.dart';

class EmptyPosts extends StatelessWidget {
  final VoidCallback? onRetry;

  const EmptyPosts({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.article_outlined,
            size: 96,
            color: context.colorScheme.outline.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            AppConstants.noPostsTitle,
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            AppConstants.noPostsSubtitle,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          if (onRetry != null)
            FilledButton(
              onPressed: onRetry,
              child: const Text(AppConstants.retry),
            ),
        ],
      ),
    );
  }
}
