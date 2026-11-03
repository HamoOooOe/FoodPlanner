import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/auth/logout_flow.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';

/// Shared logout action used by Profile button and Options menu (Task AB-12).
Future<void> requestLogout(BuildContext context) async {
  AuthRepository? authRepo;
  try {
    authRepo = context.read<AuthRepository>();
  } catch (_) {
    authRepo = null;
  }
  final UserEntity? user = authRepo?.currentUser;
  final bool isGuest = user == null || user.isAnonymous;

  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext ctx) => AlertDialog(
      title: Text(isGuest ? 'Exit Guest Mode?' : 'Log Out?'),
      content: Text(
        isGuest
            ? 'Do you want to exit guest mode and return to the login screen?'
            : 'Are you sure you want to log out of your account?',
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(isGuest ? 'Sign In' : 'Log Out'),
        ),
      ],
    ),
  );

  if (confirmed == true && context.mounted) {
    await logoutFlow(context);
  }
}
