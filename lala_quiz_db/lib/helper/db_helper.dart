import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  Future<Database> openDb() async{
    String path = join(await getDatabasesPath(),"lolo.db");
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async{
        await db.execute(
          """CREATE TABLE IF NOT EXISTS users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          lastname TEXT
          )"""
        );
      },
      );
  }
    

    Future<void> insertUsers(String name , String lastname) async{
      final db = await openDb();
      await db.insert(
        'users',
        {'name':name , 'lastname':lastname}
      );
    }

    Future<List<Map<String,dynamic>>> getUsers() async{
      final db = await openDb();
      return db.rawQuery("SELECT * FROM users");
    }

    Future<void> deleteItem(int id) async{
      final db = await openDb();
      await db.delete(
        'user',
        where: 'id = ?',
        
        );
    }
}