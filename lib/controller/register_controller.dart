import 'dart:convert';

import '../repository/repo.dart';
import '../models/task_model.dart';
import 'package:get/get.dart';
import '../database/database_conn.dart';

class TaskRegisterController extends GetxController {
  late Repository _repository = Repository();
  DatabaseConnection _databaseConnection = DatabaseConnection();
  List<SmartTaskModel> ctrlModel = [];

  createService() {
    print("controller1");
    _repository = Repository();
  }

  insertService(SmartTaskModel lmodel) async {
    print("controller2");
    return await _repository.insertItems('tab_reg', lmodel.toJson());
  }

  updateService(SmartTaskModel lmodel) async {
    return await _repository.updateItems('tab_reg', lmodel.toJson());
  }

  Future<SmartTaskModel> readByID(id) async {
    final maps = await _repository.readID('tab_reg', '$id');
    if (maps.isNotEmpty) {
      return SmartTaskModel.fromJson(maps.first);
    } else {
      throw Exception('ID $id not found');
    }
  }

  Future<List<SmartTaskModel>> readAll() async {
    //working
    final List<Map<String, Object?>> user2 = await _repository.readItems(
      'tab_reg',
    );

    String jsondata = json.encode(user2);
    print(jsondata);
    List<SmartTaskModel> rt_list = User_FromJson(jsondata);

    ctrlModel = rt_list;

    return rt_list;
  }

  List<SmartTaskModel> User_FromJson(String jsonData) {
    final data = json.decode(jsonData);
    return List<SmartTaskModel>.from(
      data.map((item) => SmartTaskModel.fromJson(item)),
    ).toList();
  }

  Future<List<SmartTaskModel>> getTask() async {
    final List<Map<String, Object?>> user2 = await _repository.readItems(
      'tab_reg',
    );
    return user2.map((e) => SmartTaskModel.fromJson(e)).toList();
  }

  Future<void> markCompleted(String id) async {
    final db = await _databaseConnection.database;

    await db.update(
      'tab_reg', // your table name
      {'is_completed': 'true'},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<SmartTaskModel>> getsearchTitle(String swhere) async {
    final db = await _databaseConnection.database;

    final result = await db.query(
      'tab_reg',
      where: ' title LIKE ? ',
      whereArgs: ['$swhere%'],
    );

    final items = result.map((e) => SmartTaskModel.fromJson(e)).toList();

    // ctrltemmode = items;

    return items;
  }

  Future<List<SmartTaskModel>> getCompleted() async {
    final db = await _databaseConnection.database;

    final result = await db.rawQuery(
      "SELECT * FROM tab_reg WHERE is_completed='true' ",
    );

    final items = result.map((e) => SmartTaskModel.fromJson(e)).toList();

    // ctrltemmode = items;

    return items;
  }

  Future<List<SmartTaskModel>> getPending() async {
    final db = await _databaseConnection.database;

    final result = await db.rawQuery(
      "SELECT * FROM tab_reg WHERE is_completed='false'",
    );

    final items = result.map((e) => SmartTaskModel.fromJson(e)).toList();

    // ctrltemmode = items;

    return items;
  }
}
