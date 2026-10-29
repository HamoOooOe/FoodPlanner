import 'package:flutter/material.dart';

/// App color definitions adhering to Material 3 styling.
abstract final class AppColors {
  // Brand Colors (Warm Culinary / Amber & Terracotta Accent)
  static const Color primary = Color(
    0xFFE65100,
  ); // Deep Orange / Culinary Amber
  static const Color onPrimary = Colors.white;
  static const Color primaryContainer = Color(0xFFFFDBCF);
  static const Color onPrimaryContainer = Color(0xFF380D00);

  static const Color secondary = Color(0xFF2E7D32); // Fresh Herb Green
  static const Color onSecondary = Colors.white;
  static const Color secondaryContainer = Color(0xFFA5D6A7);
  static const Color onSecondaryContainer = Color(0xFF00390E);

  static const Color tertiary = Color(0xFFF57C00);
  static const Color onTertiary = Colors.white;

  // Neutral Colors (Light)
  static const Color backgroundLight = Color(0xFFFBFBFB);
  static const Color surfaceLight = Colors.white;
  static const Color onSurfaceLight = Color(0xFF1C1B1F);
  static const Color outlineLight = Color(0xFF79747E);

  // Neutral Colors (Dark)
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color onSurfaceDark = Color(0xFFE6E1E5);
  static const Color outlineDark = Color(0xFF938F99);

  // Status Colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Colors.white;
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
}
