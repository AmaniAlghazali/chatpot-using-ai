import 'dart:developer';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqlFliteModel {
  static Database? _db;
  Future<Database?> get db async {
    _db ??= await initialDb();
    return _db;
  }

  initialDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'mydatabase6.db');
    Database myDb = await openDatabase(path, onCreate: (db, version) async {
      await db.execute(
          "CREATE TABLE chat (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,question TEXT NOT NULL,answer TEXT NOT NULL)");
      await db.execute(
          "CREATE TABLE user (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,username TEXT NOT NULL,pass TEXT NOT NULL)");
    }, version: 1);
    log('Successssssssssssssssssssssssssssssssssss');
    return myDb;
  }

  readData(String sql) async {
    Database? myDb = await db;
    List<Map> response = await myDb!.rawQuery(sql);
    return response;
  }

  insertData(String sql, List<dynamic> params) async {
    Database? myDb = await db;
    int response = await myDb!.rawInsert(sql,params);
    return response;
  }
}
//*************************************************************************************000 */