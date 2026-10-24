import '../models/planned_meal.dart';

/// Abstract contract for managing meal calendar planning.
abstract interface class PlannerRepository {
  /// Emits real-time planned meals for a given [date].
  Stream<List<PlannedMeal>> watchMealsForDate(DateTime date);

  /// Fetches planned meals scheduled on [date].
  Future<List<PlannedMeal>> getMealsForDate(DateTime date);

  /// Fetches planned meals scheduled within a 7-day window from [startDate].
  Future<List<PlannedMeal>> getMealsForWeek(DateTime startDate);

  /// Schedules a meal into the calendar plan.
  Future<void> addMealToPlan(PlannedMeal meal);

  /// Removes a scheduled meal entry by its plan [id].
  Future<void> removeMealFromPlan(String id);

  /// Clears all planned meals.
  Future<void> clearPlan();
}
