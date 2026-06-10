import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._internal();
  DBHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'rent_wheel.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE customer (
            id INTEGER PRIMARY KEY,
            first_name TEXT NOT NULL,
            last_name TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE booking_draft (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS booking_draft (
              key TEXT PRIMARY KEY,
              value TEXT NOT NULL
            )
          ''');
        }
      },
    );
  }

  Future<void> saveCustomerName(String firstName, String lastName) async {
    final db = await database;
    await db.insert(
      'customer',
      {'id': 1, 'first_name': firstName, 'last_name': lastName},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, String>?> getCustomerName() async {
    final db = await database;
    final result = await db.query('customer', where: 'id = ?', whereArgs: [1]);
    if (result.isEmpty) return null;
    return {
      'first_name': result.first['first_name'] as String,
      'last_name': result.first['last_name'] as String,
    };
  }

  Future<void> saveDraftValue(String key, String value) async {
    final db = await database;
    await db.insert(
      'booking_draft',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getDraftValue(String key) async {
    final db = await database;
    final result = await db.query('booking_draft', where: 'key = ?', whereArgs: [key]);
    if (result.isEmpty) return null;
    return result.first['value'] as String;
  }
}
