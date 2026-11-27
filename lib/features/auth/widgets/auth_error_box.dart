import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes_utils.dart';

/// Renders accessible error banner with theme styling.
class AuthErrorBox extends StatelessWidget {
  const AuthErrorBox({super.key, required this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    if (error == null || error!.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Semantics(
        liveRegion: true,
        child: Text(
          error!,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
      ),
    );
  }
}
