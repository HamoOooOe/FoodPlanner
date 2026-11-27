import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.search_off,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizesUtils.radius(AppSpacing.xl)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: AppSizesUtils.radius(64),
              color: theme.colorScheme.outline,
            ),
            SizedBox(height: AppSizesUtils.sizeH(AppSpacing.lg)),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: AppSizesUtils.fontSize(16),
              ),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              SizedBox(height: AppSizesUtils.sizeH(AppSpacing.sm)),
              Text(
                message!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: AppSizesUtils.fontSize(14),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null) ...[
              SizedBox(height: AppSizesUtils.sizeH(AppSpacing.lg)),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: Size(
                    AppSizesUtils.sizeW(160),
                    AppSizesUtils.sizeH(AppSpacing.minTarget),
                  ),
                ),
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
