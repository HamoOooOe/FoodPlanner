import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';

/// One-line error with Retry, for short strips (e.g. the category row).
class InlineError extends StatelessWidget {
  const InlineError({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizesUtils.sizeW(AppSpacing.lg),
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off, color: theme.colorScheme.error),
          SizedBox(width: AppSizesUtils.sizeW(AppSpacing.md)),
          Expanded(
            child: Text(message, maxLines: 2, overflow: TextOverflow.ellipsis),
          ),
          TextButton(
            style: TextButton.styleFrom(
              minimumSize: Size(0, AppSizesUtils.sizeH(AppSpacing.minTarget)),
            ),
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
