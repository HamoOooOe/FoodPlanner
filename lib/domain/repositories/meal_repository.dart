import '../models/area.dart';
import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_summary.dart';

/// Abstract contract for meal browsing, searching, and details.
///
/// Implemented by remote/local data sources in `lib/data/repositories/`.
abstract interface class MealRepository {
  /// Fetches complete details for a specific meal by [id].
  Future<Meal> getMealDetails(String id);

  /// Fetches a single random meal of the day.
  Future<Meal> getRandomMeal();

  /// Fetches meal summaries matching the given [category].
  Future<List<MealSummary>> getMealsByCategory(String category);

  /// Fetches meal summaries matching the given [area].
  Future<List<MealSummary>> getMealsByArea(String area);

  /// Fetches meal summaries matching the given [ingredient].
  Future<List<MealSummary>> getMealsByIngredient(String ingredient);

  /// Searches for meal summaries starting with the specified first [letter].
  Future<List<MealSummary>> searchByLetter(String letter);

  /// Searches for meals matching the given search query text.
  Future<List<MealSummary>> searchByName(String query);

  /// Fetches all available categories.
  Future<List<Category>> getCategories();

  /// Fetches all available culinary areas/regions.
  Future<List<Area>> getAreas();
}
