import 'package:act10/model/product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path_dart;


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = path_dart.join(dbPath, 'products_manager.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tableProducts(
            $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
            $columnSku TEXT NOT NULL,
            $columnName TEXT NOT NULL,
            $columnDescription TEXT,
            $columnPrice REAL NOT NULL,
            $columnDiscountedPrice REAL NOT NULL,
            $columnQuantity INTEGER NOT NULL,
            $columnManufacturer TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertProduct(Product product) async {
    final db = await database;
    final map = product.toMap()..remove(columnId);
    return db.insert(
      tableProducts,
      map,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Product>> getProducts() async {
    final db = await database;
    final maps = await db.query(tableProducts, orderBy: '$columnId DESC');
    return maps.map((e) => Product.fromMap(e)).toList();
  }

  Future<List<Product>> getProductsAscending() async {
    final db = await database;
    final maps = await db.query(tableProducts, orderBy: '$columnName ASC');
    return maps.map((e) => Product.fromMap(e)).toList();
  }

  Future<int> updateProduct(Product product) async {
    final db = await database;
    return db.update(
      tableProducts,
      product.toMap(),
      where: '$columnId = ?',
      whereArgs: [product.id],
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;
    return db.delete(tableProducts, where: '$columnId = ?', whereArgs: [id]);
  }
}
