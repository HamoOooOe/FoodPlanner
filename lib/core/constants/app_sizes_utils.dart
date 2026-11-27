import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

/// Centralized responsive size utilities and constants.
abstract final class AppSizesUtils {
  // Reference design size (Figma design dimensions: 375 x 812)
  static const double designWidth = 375;
  static const double designHeight = 812;

  // Responsive size functions
  static double sizeH(double size) => size.h;
  static double sizeW(double size) => size.w;
  static double fontSize(double size) => size.sp;
  static double radius(double size) => size.r;
}

class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  /// Minimum touch target (dp).
  static const double minTarget = 48;
}

class AppRadius {
  const AppRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 20;
  static const double pill = 999;

  static BorderRadius get card => BorderRadius.circular(md);
  static BorderRadius get sheet =>
      const BorderRadius.vertical(top: Radius.circular(lg));
}
