import 'package:drift/drift.dart';

import '../app_database.dart';

class FavoritesDao {
  FavoritesDao(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$FavoritesTable, FavoriteRow> _forUser(String userId) =>
      _db.select(_db.favorites)
        ..where((t) => t.userId.equals(userId))
        ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]);

  Stream<List<FavoriteRow>> watchAll(String userId) => _forUser(userId).watch();

  Future<List<FavoriteRow>> getAll(String userId) => _forUser(userId).get();

  Stream<bool> watchIsFavorite(String userId, String mealId) =>
      (_db.select(_db.favorites)
            ..where((t) => t.userId.equals(userId) & t.mealId.equals(mealId)))
          .watch()
          .map((rows) => rows.isNotEmpty);

  Future<void> insert(FavoritesCompanion row) =>
      _db.into(_db.favorites).insertOnConflictUpdate(row);

  Future<void> delete(String userId, String mealId) => (_db.delete(
    _db.favorites,
  )..where((t) => t.userId.equals(userId) & t.mealId.equals(mealId))).go();

  Future<void> deleteAll(String userId) =>
      (_db.delete(_db.favorites)..where((t) => t.userId.equals(userId))).go();
}
