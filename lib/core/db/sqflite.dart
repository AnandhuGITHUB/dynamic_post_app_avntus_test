import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();

    _database = await openDatabase(
      join(dbPath, 'dynamic_post_app.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE posts(
          id INTEGER PRIMARY KEY,
          userId INTEGER,
          title TEXT,
          body TEXT
        )
        ''');
        await db.execute('''
        CREATE TABLE pending_posts(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          body TEXT,
          userId INTEGER
        )
        ''');
        await db.execute('''
          CREATE TABLE favorites(
            id INTEGER PRIMARY KEY,
            userId INTEGER,
            title TEXT,
            body TEXT
          )
        ''');
      },
    );

    return _database!;
  }
}
