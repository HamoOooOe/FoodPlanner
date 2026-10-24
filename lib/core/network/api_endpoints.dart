/// TheMealDB API endpoints and URL configuration constants.
abstract final class ApiEndpoints {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1/';

  // Endpoints
  static const String search = 'search.php';
  static const String lookup = 'lookup.php';
  static const String random = 'random.php';
  static const String filter = 'filter.php';
  static const String categories = 'categories.php';
  static const String list = 'list.php';

  // Ingredient thumbnail helpers
  static String ingredientSmallImage(String ingredient) =>
      'https://www.themealdb.com/images/ingredients/${Uri.encodeComponent(ingredient)}-Small.png';

  static String ingredientMediumImage(String ingredient) =>
      'https://www.themealdb.com/images/ingredients/${Uri.encodeComponent(ingredient)}.png';
}
