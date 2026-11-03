import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';
import '../router/app_routes.dart';
import '../theme/app_radius.dart';

/// Checks if a [user] is a guest / anonymous user or unauthenticated.
bool isGuestUser(UserEntity? user) {
  if (user == null) return true;
  return user.isAnonymous;
}

/// Enforces the guest gate (Task AB-08).
///
/// If the current user is a guest (anonymous) or unauthenticated, displays an alert dialog
/// explaining that authentication is needed to perform [reason] (e.g., 'save favorites', 'plan meals').
///
/// Returns:
/// - `true` if the user is already authenticated.
/// - `false` if user is guest and dismissed/cancelled the dialog.
Future<bool> requireAuth(BuildContext context, {required String reason}) async {
  final AuthRepository authRepo = context.read<AuthRepository>();
  final UserEntity? currentUser = authRepo.currentUser;

  if (currentUser != null && !currentUser.isAnonymous) {
    return true;
  }

  final bool? shouldSignIn = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      final ThemeData theme = Theme.of(dialogContext);
      final ColorScheme colors = theme.colorScheme;

      return AlertDialog(
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        icon: Icon(Icons.lock_outline_rounded, size: 40, color: colors.primary),
        title: const Text('Sign In Required'),
        content: Text(
          'You need to sign in to $reason. Would you like to sign in now?',
          style: theme.textTheme.bodyMedium,
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.smAll,
              ),
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop(true);
              context.push(AppRoutes.login);
            },
            child: const Text('Sign In'),
          ),
        ],
      );
    },
  );

  return shouldSignIn ?? false;
}
