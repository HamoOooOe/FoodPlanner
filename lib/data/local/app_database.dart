import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

export 'daos/favorites_dao.dart';
export 'daos/planned_dao.dart';

part 'tables/favorites_table.dart';
part 'tables/planned_meals_table.dart';
part 'app_database.g.dart';

@DriftDatabase(tables: [Favorites, PlannedMeals])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// App-private on-disk database.
  factory AppDatabase.open() => AppDatabase(
    LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      return NativeDatabase.createInBackground(
        File(p.join(dir.path, 'food_planner.sqlite')),
      );
    }),
  );

  /// In-memory database for tests.
  factory AppDatabase.memory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Future schema changes go here, one `if (from < N)` block per version.
    },
  );
}
