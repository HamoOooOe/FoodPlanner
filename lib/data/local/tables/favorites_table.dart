part of '../app_database.dart';

/// Favorites keep a FULL meal snapshot so Details works offline.
@DataClassName('FavoriteRow')
class Favorites extends Table {
  TextColumn get userId => text()();
  TextColumn get mealId => text()();
  TextColumn get name => text()();
  TextColumn get thumb => text().withDefault(const Constant(''))();
  TextColumn get category => text().withDefault(const Constant(''))();
  TextColumn get area => text().withDefault(const Constant(''))();
  TextColumn get instructions => text().withDefault(const Constant(''))();
  TextColumn get youtube => text().withDefault(const Constant(''))();
  TextColumn get ingredientsJson => text().withDefault(const Constant('[]'))();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {userId, mealId};
}
