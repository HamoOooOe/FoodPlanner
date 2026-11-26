import '../result.dart';

abstract class ReminderService {
  /// Schedules a reminder for a planned meal. Rejects times in the past.
  Future<Result<void>> schedule({
    required int plannedId,
    required String mealId,
    required String mealName,
    required DateTime at,
  });
  Future<void> cancel(int plannedId);
}
