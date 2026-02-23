import 'dart:io';

// import 'package:sqflite_common/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
// import 'dart:io';

class DatabaseConnection {
  Future<Database> setDatabase() async {
    print("createservice Creation works");
    var database = initDb();
    return database;
  }

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    } else {
      _database = await initDb();
      return _database!;
    }
  }

  String? ls_db;
  Future<Database> initDb() async {
    //here is the initDB function inside here make path, join and open database that created
    if (Platform.isWindows || Platform.isLinux) {
      sqfliteFfiInit();
      final databaseFactory = databaseFactoryFfi;
      final appDocumentsDir = await getApplicationDocumentsDirectory();
      final dbPath = join(appDocumentsDir.path, "databases", "smarttask5.db");
      ls_db = appDocumentsDir.path;
      final winLinuxDB = await databaseFactory.openDatabase(
        dbPath,
        options: OpenDatabaseOptions(version: 1, onCreate: _oncreate),
      );
      return winLinuxDB;
    } else if (Platform.isAndroid || Platform.isIOS || Platform.isMacOS) {
      final documentsDirectory = await getApplicationDocumentsDirectory();
      final path = join(documentsDirectory.path, "smarttask5.db");
      final iOSAndroidDB = await openDatabase(
        path,
        version: 1,
        onCreate: _oncreate,
      );
      return iOSAndroidDB;
    }
    throw Exception("Unsupported platform");
  }
  // final documentDirectory = await getApplicationDocumentsDirectory();
  // final path = join(documentDirectory.path, "finance");
  // return await openDatabase(path, version: 1, onCreate: _oncreate);

  Future<void> _oncreate(Database database, int version) async {
    await database.execute("PRAGMA foreign_keys = ON");
    String sql = """CREATE TABLE IF NOT EXISTS tab_user(
    id TEXT PRIMARY KEY ,
    username TEXT,
    password TEXT,
    theme TEXT,
    phone_no TEXT
    );
    """;
    await database.execute(sql);

    await database.execute(
      '''CREATE TABLE IF NOT EXISTS tab_reg(id INTEGER PRIMARY KEY AUTOINCREMENT,
     title TEXT,
     userId TEXT,
    description TEXT,
    is_completed TEXT,
    due_date DATETIME,
    priority TEXT,
    category TEXT,
    create_at TEXT,
    update_at TEXT,
  FOREIGN KEY (userId) REFERENCES tab_user(id) ON DELETE CASCADE)''',
    );
  }
}
