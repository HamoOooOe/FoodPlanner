import 'dart:async';

import '../../domain/models/planned_meal.dart';
import '../../domain/repositories/planner_repository.dart';

/// In-memory [PlannerRepository]; state is lost when the app restarts.
class FakePlannerRepository implements PlannerRepository {
  FakePlannerRepository({List<PlannedMeal> initial = const <PlannedMeal>[]})
    : _items = List<PlannedMeal>.of(initial);

  final List<PlannedMeal> _items;
  final StreamController<void> _changes = StreamController<void>.broadcast();

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<PlannedMeal> _forDate(DateTime date) => _items
      .where((PlannedMeal m) => _sameDay(m.date, date))
      .toList(growable: false);

  @override
  Stream<List<PlannedMeal>> watchMealsForDate(DateTime date) async* {
    yield _forDate(date);
    await for (final _ in _changes.stream) {
      yield _forDate(date);
    }
  }

  @override
  Future<List<PlannedMeal>> getMealsForDate(DateTime date) async =>
      _forDate(date);

  @override
  Future<List<PlannedMeal>> getMealsForWeek(DateTime startDate) async {
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = start.add(const Duration(days: 7));
    return _items
        .where(
          (PlannedMeal m) => !m.date.isBefore(start) && m.date.isBefore(end),
        )
        .toList(growable: false);
  }

  @override
  Future<void> addMealToPlan(PlannedMeal meal) async {
    _items.add(meal);
    _changes.add(null);
  }

  @override
  Future<void> removeMealFromPlan(String id) async {
    _items.removeWhere((PlannedMeal m) => m.id == id);
    _changes.add(null);
  }

  @override
  Future<void> clearPlan() async {
    _items.clear();
    _changes.add(null);
  }

  Future<void> dispose() => _changes.close();
}
