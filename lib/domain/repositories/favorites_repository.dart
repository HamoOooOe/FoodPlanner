import '../models/meal.dart';
import '../result.dart';

abstract class FavoritesRepository {
  Stream<List<Meal>> watchFavorites(String userId);
  Stream<bool> watchIsFavorite(String userId, String mealId);
  Future<List<Meal>> getAll(String userId);
  Future<Result<void>> add(String userId, Meal meal);
  Future<Result<void>> remove(String userId, String mealId);
  Future<void> clear(String userId);
}
