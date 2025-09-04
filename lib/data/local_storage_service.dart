//
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalStorageService {
  static Database? _db;

  static Future<Database> initDB() async {
    if (_db != null) return _db!;
    String path = join(await getDatabasesPath(), "fitness_tracker.db");
    _db = await openDatabase(
      path,
      version: 2, // 🔹 Version change kiya (1 → 2) taki new tables create ho
      onCreate: (db, version) async {
        // Existing tables
        await db.execute('''
          CREATE TABLE steps(
            id INTEGER PRIMARY KEY AUTOINCREMENT, 
            date TEXT, 
            count INTEGER
          );
        ''');

        await db.execute('''
          CREATE TABLE workouts(
            id INTEGER PRIMARY KEY AUTOINCREMENT, 
            type TEXT, 
            duration INTEGER, 
            date TEXT
          );
        ''');

        await db.execute('''
          CREATE TABLE calories(
            id INTEGER PRIMARY KEY AUTOINCREMENT, 
            type TEXT, 
            amount INTEGER, 
            date TEXT
          );
        ''');

        // 🔹 New Table: Water Intake
        await db.execute('''
          CREATE TABLE water_intake(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            amount INTEGER
          );
        ''');

        // 🔹 New Table: Sleep Tracker
        await db.execute('''
          CREATE TABLE sleep_tracker(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            hours REAL
          );
        ''');
      },
      // Agar future me aur tables add karne hoon to upgrade handle karne k liye
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE water_intake(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              date TEXT,
              amount INTEGER
            );
          ''');

          await db.execute('''
            CREATE TABLE sleep_tracker(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              date TEXT,
              hours REAL
            );
          ''');
        }
      },
    );
    return _db!;
  }

  static Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await initDB();
    return await db.insert(table, data);
  }

  static Future<List<Map<String, dynamic>>> query(String table) async {
    final db = await initDB();
    return await db.query(table, orderBy: "id DESC");
  }

  static Future<int> delete(String table, int id) async {
    final db = await initDB();
    return await db.delete(table, where: "id = ?", whereArgs: [id]);
  }

  static Future<int> update(String table, Map<String, dynamic> data) async {
    final db = await initDB();
    return await db.update(
      table,
      data,
      where: "id = ?",
      whereArgs: [data['id']],
    );
  }
}
