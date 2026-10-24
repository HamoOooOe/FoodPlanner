import 'package:flutter/material.dart';
import '../network/failures.dart';

/// Reusable typed error presentation widget with retry action.
class AppErrorWidget extends StatelessWidget {
  const AppErrorWidget({
    super.key,
    required this.failure,
    this.onRetry,
  });

  final Failure failure;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              _getIconForFailure(failure),
              size: 56,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              _getTitleForFailure(failure),
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              failure.message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...<Widget>[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getIconForFailure(Failure failure) {
    return switch (failure) {
      NetworkFailure() => Icons.wifi_off_rounded,
      ServerFailure() => Icons.cloud_off_rounded,
      CacheFailure() => Icons.storage_rounded,
      AuthFailure() => Icons.lock_outline_rounded,
      NotFoundFailure() => Icons.search_off_rounded,
      ValidationFailure() => Icons.info_outline_rounded,
      UnknownFailure() => Icons.error_outline_rounded,
    };
  }

  String _getTitleForFailure(Failure failure) {
    return switch (failure) {
      NetworkFailure() => 'Network Problem',
      ServerFailure() => 'Server Error',
      CacheFailure() => 'Storage Error',
      AuthFailure() => 'Authentication Error',
      NotFoundFailure() => 'Not Found',
      ValidationFailure() => 'Invalid Input',
      UnknownFailure() => 'Something Went Wrong',
    };
  }
}
