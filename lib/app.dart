import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

/// Root widget: theme + router. Dependencies come from Riverpod providers.
class FoodPlannerApp extends ConsumerWidget {
  const FoodPlannerApp({super.key, this.googleFonts = true});

  /// Set to false in tests so the theme never tries to download fonts.
  final bool googleFonts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Food Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(googleFonts: googleFonts),
      darkTheme: AppTheme.dark(googleFonts: googleFonts),
      themeMode: ThemeMode.system,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
