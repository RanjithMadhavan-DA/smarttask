// import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../database/database_conn.dart';

class Repository {
  late DatabaseConnection _databaseConnection;
  Repository() {
    _databaseConnection = DatabaseConnection();
  }

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    } else {
      print("repo move for initDb()");
      _database = await _databaseConnection.setDatabase();
      return _database!;
    }
  }

  insertItems(table, data) async {
    var connection = await database;
    print('inserted');
    return await connection.insert(table, data);
  }

  updateItems(table, model) async {
    var connection = await database;
    return await connection.update(
      table,
      model,
      where: 'id=?',
      whereArgs: [model['id']],
    );
  }

  readID(table, data) async {
    var connection = await database;
    return await connection.query(table, where: 'id=?', whereArgs: [data]);
  }

  readItems(table) async {
    var connection = await database;
    return await connection.query(table);
  }
}
