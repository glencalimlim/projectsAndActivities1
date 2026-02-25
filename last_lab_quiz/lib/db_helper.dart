import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class DbHelper {
   Future<Database> openDb() async{
    String path = join(await getDatabasesPath(),"lab.db");
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async{
        await db.execute("""
CREATE TABLE IF NOT EXISTS users(
id INTEGER PRIMARY KEY AUTOINCREMENT,
item TEXT
);
""");
      },
    );
   }

Future<List<Map<String,dynamic>>> getUser() async{
final db = await openDb();
return db.query("users");
}

Future<void> insertData(String item) async{
  final db = await openDb();
  await db.insert('users', {
    'item':item
  });
}

Future<void> delete(int id) async{
final db = await openDb();
await db.delete('user',
where: 'id = ?',
whereArgs: [id]
);
}


}