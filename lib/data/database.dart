import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/student.dart';
import 'sample_students.dart';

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

        await db.insert('users', {
          'name': 'Demo',
          'username': 'demo',
          'email': 'demo@amicie.app',
          'password': 'demo',
          'city': 'Athens',
        });

        for (final student in sampleStudents) {
          final id = await db.insert('users', {
            'name': student.name,
            'city': student.city,
          });
        
        for (final hobby in student.hobbies) {
          await db.insert('user_hobbies', {'user_id': id, 'hobby': hobby});
          }
        }
      },
    );
    return _db!;
  }

  static Future<List<Student>> getStudentsInCity(String city, int excludeUserId) async {
    final db = await instance;
    final rows = await db.query(
      'users',
      where: 'city = ? AND id != ?',
      whereArgs: [city, excludeUserId],
    );

    final students = <Student>[];
    for (final row in rows) {
      final hobbyRows = await db.query(
        'user_hobbies',
        where: 'user_id = ?',
        whereArgs: [row['id']],
      );
      students.add(Student(
        name: row['name'] as String,
        city: row['city'] as String,
        hobbies: hobbyRows.map((h) => h['hobby'] as String).toList(),
      ));
    }
    return students;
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