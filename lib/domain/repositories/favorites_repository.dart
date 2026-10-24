import '../models/meal_summary.dart';

/// Abstract contract for managing locally persisted favorite meals.
abstract interface class FavoritesRepository {
  /// Emits real-time updates whenever the favorites collection changes.
  Stream<List<MealSummary>> watchFavorites();

  /// Fetches the current list of favorite meals.
  Future<List<MealSummary>> getFavorites();

  /// Checks if a meal with [mealId] is currently marked as favorite.
  Future<bool> isFavorite(String mealId);

  /// Adds a meal to favorites.
  Future<void> addFavorite(MealSummary meal);

  /// Removes a meal with [mealId] from favorites.
  Future<void> removeFavorite(String mealId);

  /// Toggles favorite status for [meal].
  Future<void> toggleFavorite(MealSummary meal);
}
