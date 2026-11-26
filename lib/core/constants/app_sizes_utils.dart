import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

/// Centralized responsive size utilities and constants.
abstract final class AppSizesUtils {
  // Standard design reference dimensions (e.g., standard mobile screen: 375 x 812)
  static const double designWidth = 375;
  static const double designHeight = 812;

  // Responsive getters using ScreenUtilPlus
  static double get screenWidth => ScreenUtilPlus().screenWidth;
  static double get screenHeight => ScreenUtilPlus().screenHeight;
  static double get scaleWidth => ScreenUtilPlus().scaleWidth;
  static double get scaleHeight => ScreenUtilPlus().scaleHeight;
  static double get statusBarHeight => ScreenUtilPlus().statusBarHeight;
  static double get bottomBarHeight => ScreenUtilPlus().bottomBarHeight;

  // Convenient helper methods for responsive adaptation
  static double setWidth(num width) => width.w;
  static double setHeight(num height) => height.h;
  static double setRadius(num radius) => radius.r;
  static double setSp(num fontSize) => fontSize.sp;
}
