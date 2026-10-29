import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';

/// Root widget: theme + router. Dependencies are injected above this widget
/// with `RepositoryProvider` (see `main.dart`).
class FoodPlannerApp extends StatelessWidget {
  const FoodPlannerApp({
    super.key,
    required this.router,
    this.googleFonts = true,
  });

  /// Built once by the caller so a rebuild never resets navigation.
  final GoRouter router;

  /// Set to false in tests so the theme never tries to download fonts.
  final bool googleFonts;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Food Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(googleFonts: googleFonts),
      darkTheme: AppTheme.dark(googleFonts: googleFonts),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
