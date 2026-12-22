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

  static Future<void> saveHobbies(int userId, Set<String> hobbies) async {
    final db = await instance;
    await db.delete('user_hobbies', where: 'user_id = ?', whereArgs: [userId]);
    for (final hobby in hobbies) {
      await db.insert('user_hobbies', {'user_id': userId, 'hobby': hobby});
    }
  }

  static Future<void> addFriend(int userId, String friendName) async {
    final db = await instance;
    await db.insert('friends', {'user_id': userId, 'friend_name': friendName});
  }

  static Future<void> removeFriend(int userId, String friendName) async {
    final db = await instance;
    await db.delete(
      'friends',
      where: 'user_id = ? AND friend_name = ?',
      whereArgs: [userId, friendName],
    );
  }

    static Future<List<String>> getFriends(int userId) async {
    final db = await instance;
    final rows = await db.query('friends', where: 'user_id = ?', whereArgs: [userId]);
    return rows.map((row) => row['friend_name'] as String).toList();
  }
}