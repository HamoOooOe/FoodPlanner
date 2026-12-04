part of '../app_database.dart';

/// Planned meals: the day is a local calendar day string (`yyyy-MM-dd`),
/// never a timestamp, to avoid timezone bugs.
@DataClassName('PlannedRow')
class PlannedMeals extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get mealId => text()();
  TextColumn get day => text()();
  TextColumn get snapshot => text()();
  DateTimeColumn get reminderAt => dateTime().nullable()();
  TextColumn get userId => text()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {userId, mealId, day},
  ];
}
