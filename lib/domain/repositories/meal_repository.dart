import '../models/area.dart';
import '../models/ingredient_item.dart';
import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/meal_summary.dart';
import '../result.dart';

abstract class MealRepository {
  Future<Result<Meal>> random();
  Future<Result<List<MealCategory>>> categories();
  Future<Result<List<Area>>> areas();
  Future<Result<List<IngredientItem>>> ingredients();
  Future<Result<List<MealSummary>>> byCategory(String category);
  Future<Result<List<MealSummary>>> byArea(String area);
  Future<Result<List<MealSummary>>> byIngredient(String ingredient);
  Future<Result<Meal>> lookup(String id);
  Future<Result<List<Meal>>> searchByLetter(String letter);
}
