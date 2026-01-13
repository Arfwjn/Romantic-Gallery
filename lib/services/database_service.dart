import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/gallery_item.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('romantic_gallery.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE gallery_items (
        id TEXT PRIMARY KEY,
        imagePath TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        dateTime TEXT NOT NULL,
        label TEXT,
        audioPath TEXT,
        latitude REAL,
        longitude REAL,
        locationName TEXT,
        isFavorite INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  Future<String> createItem(GalleryItem item) async {
    final db = await instance.database;
    await db.insert('gallery_items', item.toMap());
    return item.id;
  }

  Future<List<GalleryItem>> getAllItems() async {
    final db = await instance.database;
    final result = await db.query(
      'gallery_items',
      orderBy: 'dateTime DESC',
    );
    return result.map((map) => GalleryItem.fromMap(map)).toList();
  }

  Future<GalleryItem?> getItem(String id) async {
    final db = await instance.database;
    final result = await db.query(
      'gallery_items',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return GalleryItem.fromMap(result.first);
    }
    return null;
  }

  Future<int> updateItem(GalleryItem item) async {
    final db = await instance.database;
    return db.update(
      'gallery_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteItem(String id) async {
    final db = await instance.database;
    return db.delete(
      'gallery_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<GalleryItem>> getFavoriteItems() async {
    final db = await instance.database;
    final result = await db.query(
      'gallery_items',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'dateTime DESC',
    );
    return result.map((map) => GalleryItem.fromMap(map)).toList();
  }

  Future<List<GalleryItem>> getItemsByLabel(String label) async {
    final db = await instance.database;
    final result = await db.query(
      'gallery_items',
      where: 'label = ?',
      whereArgs: [label],
      orderBy: 'dateTime DESC',
    );
    return result.map((map) => GalleryItem.fromMap(map)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
