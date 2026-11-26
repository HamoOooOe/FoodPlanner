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

  // Screen metrics getters
  static double get screenWidth => ScreenUtilPlus().screenWidth;
  static double get screenHeight => ScreenUtilPlus().screenHeight;
  static double get statusBarHeight => ScreenUtilPlus().statusBarHeight;
  static double get bottomBarHeight => ScreenUtilPlus().bottomBarHeight;
}


