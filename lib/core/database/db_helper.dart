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
      version: 3,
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
        await _createBookingsTable(db);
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
        if (oldVersion < 3) {
          await _createBookingsTable(db);
        }
      },
    );
  }

  Future<void> _createBookingsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS bookings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        first_name TEXT,
        last_name TEXT,
        wheels TEXT,
        vehicle_type_name TEXT,
        vehicle_name TEXT,
        vehicle_image TEXT,
        start_date TEXT,
        end_date TEXT,
        created_at TEXT
      )
    ''');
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

  Future<void> clearCustomerName() async {
    final db = await database;
    await db.delete('customer');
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

  Future<void> clearDraft() async {
    final db = await database;
    await db.delete('booking_draft');
  }

  Future<int> insertBooking(Map<String, Object?> booking) async {
    final db = await database;
    return db.insert('bookings', booking);
  }

  Future<Map<String, Object?>?> getBookingById(int id) async {
    final db = await database;
    final result = await db.query('bookings', where: 'id = ?', whereArgs: [id]);
    if (result.isEmpty) return null;
    return result.first;
  }

  Future<List<Map<String, Object?>>> getAllBookings() async {
    final db = await database;
    return db.query('bookings', orderBy: 'id DESC');
  }
}
