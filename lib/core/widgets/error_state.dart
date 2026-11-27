import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';

class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.message,
    required this.onRetry,
    this.secondaryLabel,
    this.onSecondary,
  });

  final String message;
  final VoidCallback onRetry;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Scrolls instead of overflowing when placed in a short container.
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizesUtils.radius(AppSpacing.lg)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off,
              size: AppSizesUtils.radius(48),
              color: theme.colorScheme.error,
            ),
            SizedBox(height: AppSizesUtils.sizeH(AppSpacing.md)),
            Text(
              message,
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: AppSizesUtils.fontSize(16),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSizesUtils.sizeH(AppSpacing.md)),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: Size(
                  AppSizesUtils.sizeW(160),
                  AppSizesUtils.sizeH(AppSpacing.minTarget),
                ),
              ),
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
            if (secondaryLabel != null) ...[
              SizedBox(height: AppSizesUtils.sizeH(AppSpacing.xs)),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: Size(0, AppSizesUtils.sizeH(AppSpacing.minTarget)),
                ),
                onPressed: onSecondary,
                child: Text(secondaryLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
