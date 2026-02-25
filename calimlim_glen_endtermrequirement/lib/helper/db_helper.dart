import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'mytain.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    // USERS TABLE
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT,
        height INTEGER,
        weight INTEGER,
        age INTEGER,
        gender TEXT
      )
    ''');

    // FOODS TABLE (WITH MEAL TYPE)
    await db.execute('''
      CREATE TABLE foods(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        name TEXT,
        calories INTEGER,
        meal_type TEXT,
        date TEXT,
        FOREIGN KEY(user_id) REFERENCES users(id)
      )
    ''');
  }

  // ================= USERS =================

  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;
    return await db.insert('users', user);
  }

  Future<bool> emailExists(String email) async {
    final db = await database;
    final res =
        await db.query('users', where: 'email = ?', whereArgs: [email]);
    return res.isNotEmpty;
  }

  Future<Map<String, dynamic>?> getUser(
      String email, String password) async {
    final db = await database;
    final res = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return res.isNotEmpty ? res.first : null;
  }

  Future<Map<String, dynamic>?> getUserById(int id) async {
    final db = await database;
    final res =
        await db.query('users', where: 'id = ?', whereArgs: [id]);
    return res.isNotEmpty ? res.first : null;
  }

  Future<int> updateUser(int userId, Map<String, dynamic> data) async {
    final db = await database;
    return await db.update(
      'users',
      data,
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  // ================= FOODS =================

  Future<int> insertFood(Map<String, dynamic> food) async {
    final db = await database;
    return await db.insert('foods', food);
  }

  Future<List<Map<String, dynamic>>> getFoodsByUserAndDate(
      int userId, String date) async {
    final db = await database;
    return await db.query(
      'foods',
      where: 'user_id = ? AND date = ?',
      whereArgs: [userId, date],
      orderBy: 'id DESC',
    );
  }

  Future<int> getConsumedCaloriesForDate(
      int userId, String date) async {
    final db = await database;
    final res = await db.rawQuery(
      'SELECT SUM(calories) as total FROM foods WHERE user_id = ? AND date = ?',
      [userId, date],
    );
    return res.first['total'] == null
        ? 0
        : res.first['total'] as int;
  }

  Future<int> deleteFood(int foodId) async {
    final db = await database;
    return await db.delete(
      'foods',
      where: 'id = ?',
      whereArgs: [foodId],
    );
  }

  Future<List<Map<String, dynamic>>> getTodaysFoods(int userId) async {
    final db = await database;
    String today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return await db.query(
      'foods',
      where: 'user_id = ? AND date = ?',
      whereArgs: [userId, today],
      orderBy: 'id DESC',
    );
  }

  // Update food entry
Future<int> updateFood(int foodId, Map<String, dynamic> data) async {
  final db = await database;
  return await db.update(
    'foods',
    data,
    where: 'id = ?',
    whereArgs: [foodId],
  );
}
}
