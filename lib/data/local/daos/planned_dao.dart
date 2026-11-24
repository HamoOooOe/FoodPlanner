import 'package:drift/drift.dart';

import '../app_database.dart';

class PlannedDao {
  PlannedDao(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$PlannedMealsTable, PlannedRow> _range(
    String userId,
    String startKey,
    String endKey,
  ) => _db.select(_db.plannedMeals)
    ..where(
      (t) =>
          t.userId.equals(userId) &
          t.day.isBiggerOrEqualValue(startKey) &
          t.day.isSmallerOrEqualValue(endKey),
    )
    ..orderBy([(t) => OrderingTerm.asc(t.day), (t) => OrderingTerm.asc(t.id)]);

  Stream<List<PlannedRow>> watchRange(
    String userId,
    String start,
    String end,
  ) => _range(userId, start, end).watch();

  Future<List<PlannedRow>> forDay(String userId, String day) =>
      _range(userId, day, day).get();

  Stream<PlannedRow?> watchForMeal(String userId, String mealId) =>
      (_db.select(_db.plannedMeals)
            ..where((t) => t.userId.equals(userId) & t.mealId.equals(mealId))
            ..orderBy([(t) => OrderingTerm.asc(t.day)])
            ..limit(1))
          .watchSingleOrNull();

  Future<PlannedRow?> find(String userId, String mealId, String day) =>
      (_db.select(_db.plannedMeals)..where(
            (t) =>
                t.userId.equals(userId) &
                t.mealId.equals(mealId) &
                t.day.equals(day),
          ))
          .getSingleOrNull();

  Future<int> insert(PlannedMealsCompanion row) =>
      _db.into(_db.plannedMeals).insert(row);

  Future<void> delete(int id) =>
      (_db.delete(_db.plannedMeals)..where((t) => t.id.equals(id))).go();

  Future<void> setReminder(int id, DateTime? at) =>
      (_db.update(_db.plannedMeals)..where((t) => t.id.equals(id))).write(
        PlannedMealsCompanion(reminderAt: Value(at)),
      );
}
