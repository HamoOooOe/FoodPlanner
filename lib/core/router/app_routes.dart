/// Route name constants for app navigation.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String auth = '/auth';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String search = '/search';
  static const String mealList = '/meal-list';
  static const String mealDetails = '/meal-details';
  static const String favorites = '/favorites';
  static const String planner = '/planner';
  static const String profile = '/profile';
  static const String options = '/options';
  static const String sync = '/sync';

  /// Debug-only (registered only when `kDebugMode`).
  static const String themeGallery = '/dev/theme-gallery';
}
