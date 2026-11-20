import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

abstract class LocalDataSourceService {
  Future<void> createTable(String sqlReadDb);
  Future<void> upgradeTable(String sqlUpgradeDb);
  Future<List<Map<String, dynamic>>> getDb({required String sql});
  Future<int> insert({required String sqlInsertDb});
  Future<int> update({required String sqlUpdateDb});
  Future<int> delete({required String sqlDeleteDb});
}


class LocalDataSourceServiceImpl implements LocalDataSourceService {
  Future<Database>? _db;

 Future<Database> get _database => _db ??= intialDb();

  Future<Database> intialDb() async {
    final dbPath = await getDatabasesPath();
    return openDatabase(join(dbPath, "location.db"), version: 1);
  }

  @override
  Future<void> createTable(String createTableDb) async {
    final db = await _database;
    await db.execute(createTableDb);
  }

  @override
  Future<void> upgradeTable(String upgradeTableDb) async {
    final db = await _database;
    await db.execute(upgradeTableDb);
  }

  @override
  Future<List<Map<String, dynamic>>> getDb({required String sql}) async {
    final db = await _database;
    final List<Map<String, Object?>> resultGet = await db.rawQuery(sql);
    return resultGet;
  }

  @override
  Future<int> delete({required String sqlDeleteDb}) async {
    final db = await _database;
    final count = await db.rawDelete(sqlDeleteDb);
    return count;
  }

  @override
  Future<int> insert({required String sqlInsertDb}) async {
    {
      final db = await _database;
      final result = await db.rawInsert(sqlInsertDb);
      return result;
    }
  }

  @override
  Future<int> update({required String sqlUpdateDb}) async {
    final db = await _database;
    final result = await db.rawUpdate(sqlUpdateDb);
    return result;
  }
}
