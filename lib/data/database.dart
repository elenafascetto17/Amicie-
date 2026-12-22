import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get instance async {
    _db ??= await openDatabase(
      join(await getDatabasesPath(), 'amicie.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            username TEXT,
            email TEXT,
            password TEXT,
            city TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE user_hobbies (
            user_id INTEGER,
            hobby TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE friends (
            user_id INTEGER,
            friend_name TEXT
          )
        ''');
      },
    );
    return _db!;
  }
}