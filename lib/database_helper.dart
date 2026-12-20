
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'kelana_rasa.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE collections (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            collection_key TEXT NOT NULL,
            title TEXT NOT NULL,
            note TEXT NOT NULL,
            image_bytes BLOB
          )
        ''');

        await db.execute('''
          CREATE INDEX idx_collections_key
          ON collections (collection_key)
        ''');
      },
    );
  }

  // Mengambil semua koleksi berdasarkan folder.
  Future<List<Map<String, dynamic>>> getItems(
    String collectionKey,
  ) async {
    final db = await database;

    return await db.query(
      'collections',
      where: 'collection_key = ?',
      whereArgs: [collectionKey],
      orderBy: 'id DESC',
    );
  }

  // Menambahkan koleksi baru.
  Future<int> insertItem(Map<String, dynamic> item) async {
    final db = await database;

    return await db.insert(
      'collections',
      item,
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // Memperbarui koleksi.
  Future<int> updateItem(
    int id,
    Map<String, dynamic> item,
  ) async {
    final db = await database;

    return await db.update(
      'collections',
      item,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Menghapus koleksi.
  Future<int> deleteItem(int id) async {
    final db = await database;

    return await db.delete(
      'collections',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
