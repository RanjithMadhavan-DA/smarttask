import 'dart:convert';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../database/database_conn.dart';
import '../repository/repo.dart';
import '../models/user_model.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  late Repository _repository = Repository();
  DatabaseConnection _databaseConnection = DatabaseConnection();

  List<UserModel> ctrlModel = [];

  createService() {
    print("controller1");
    _repository = Repository();
  }

  insertService(UserModel model) async {
    return await _repository.insertItems('tab_user', model.toJson());
  }

  Future<UserModel?> login(String uname, String pword) async {
    var connection = await _databaseConnection.database;
    final result = await connection.rawQuery(
      """SELECT * FROM tab_user WHERE username=? AND password=?""",
      [uname, pword],
    );
    if (result.isNotEmpty) {
      return UserModel.fromJson(result.first);
    } else {
      return null;
    }
  }

  Future<void> saveUserLocally(String id, String email, String password) async {
    final db = await _databaseConnection.database; // your database instance

    await db.insert('tab_user', {
      'id': id,
      'username': email,
      'password': password,
      // default theme or pass dynamically
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<UserModel> getUserById(id) async {
    final maps = await _repository.readID('tab_user', '$id');
    if (maps.isNotEmpty) {
      return UserModel.fromJson(maps.first);
    } else {
      throw Exception('ID $id not found');
    }
  }
}
