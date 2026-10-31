import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import 'logout_action.dart';

enum _OptionsAction { about, logout }

/// Overflow menu of the main app bar (About + Logout), shown on every tab.
class OptionsMenu extends StatelessWidget {
  const OptionsMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_OptionsAction>(
      tooltip: 'Options',
      icon: const Icon(Icons.more_vert),
      onSelected: (_OptionsAction action) {
        switch (action) {
          case _OptionsAction.about:
            context.push(AppRoutes.about);
          case _OptionsAction.logout:
            requestLogout(context);
        }
      },
      itemBuilder: (BuildContext context) =>
          const <PopupMenuEntry<_OptionsAction>>[
            PopupMenuItem<_OptionsAction>(
              value: _OptionsAction.about,
              child: Text('About'),
            ),
            PopupMenuItem<_OptionsAction>(
              value: _OptionsAction.logout,
              child: Text('Logout'),
            ),
          ],
    );
  }
}
