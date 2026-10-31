import 'package:flutter/material.dart';

/// STUB shared by the Profile button and the Options menu.
///
/// Sprint 4 (MO-18) replaces it with the Yes/No confirmation dialog and
/// Abd Alrahman's `logoutFlow()`.
void requestLogout(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(const SnackBar(content: Text('Logout is coming soon.')));
}
