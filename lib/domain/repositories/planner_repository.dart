import '../models/meal.dart';
import '../models/planned_meal.dart';
import '../result.dart';

abstract class PlannerRepository {
  Stream<List<PlannedMeal>> watchRange(
    String userId,
    DateTime start,
    DateTime end,
  );
  Future<List<PlannedMeal>> plannedFor(String userId, DateTime date);
  Stream<PlannedMeal?> watchPlanFor(String userId, String mealId);
  Future<Result<PlannedMeal>> add(String userId, Meal meal, DateTime date);
  Future<void> remove(int id);
  Future<void> setReminder(int id, DateTime? reminderAt);
}
