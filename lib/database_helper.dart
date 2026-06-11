import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  // Singleton yapı için private constructor
  DatabaseHelper._init();

  // Veritabanı örneğini döndürür
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('edumap.db');
    return _database!;
  }

  // SQLite veritabanını oluşturur veya mevcut veritabanını açar
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // SQLite tablolarını oluşturur
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )
    ''');
  }

  // Favori mekanı SQLite veritabanına ekler
  Future<void> addFavorite(String name) async {
    final db = await instance.database;

    await db.insert(
      'favorites',
      {'name': name},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // SQLite veritabanındaki favori mekanları getirir
  Future<List<Map<String, dynamic>>> getFavorites() async {
    final db = await instance.database;

    return await db.query('favorites');
  }

  // Seçilen favori mekanı SQLite veritabanından siler
  Future<void> deleteFavorite(int id) async {
    final db = await instance.database;

    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Veritabanı bağlantısını kapatır
  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}