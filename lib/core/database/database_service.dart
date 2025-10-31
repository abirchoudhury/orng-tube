import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class DatabaseService {
  static Database? _database;
  static const String _databaseName = 'youtube_clone.db';
  static const int _databaseVersion = 1;

  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('Database operations are not supported on web platform');
    }
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<void> initialize() async {
    if (kIsWeb) {
      developer.log('Web platform detected - using mock database');
      return;
    }
    await database;
    developer.log('Database initialized successfully');
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), _databaseName);
    
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Videos table
    await db.execute('''
      CREATE TABLE videos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        filename TEXT NOT NULL,
        path TEXT NOT NULL UNIQUE,
        duration INTEGER NOT NULL,
        thumbnail_path TEXT,
        date_added INTEGER NOT NULL,
        last_watched INTEGER,
        folder_id INTEGER,
        is_compressed INTEGER NOT NULL DEFAULT 0,
        original_size INTEGER,
        compressed_size INTEGER,
        compression_quality TEXT,
        FOREIGN KEY (folder_id) REFERENCES folders (id)
      )
    ''');

    // Folders table
    await db.execute('''
      CREATE TABLE folders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        created_date INTEGER NOT NULL
      )
    ''');

    // Favorites table
    await db.execute('''
      CREATE TABLE favorites (
        video_id INTEGER NOT NULL,
        added_date INTEGER NOT NULL,
        PRIMARY KEY (video_id),
        FOREIGN KEY (video_id) REFERENCES videos (id)
      )
    ''');

    // Compression queue table
    await db.execute('''
      CREATE TABLE compression_queue (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        video_id INTEGER NOT NULL,
        status TEXT NOT NULL,
        quality_preset TEXT NOT NULL,
        progress REAL NOT NULL DEFAULT 0.0,
        created_date INTEGER NOT NULL,
        FOREIGN KEY (video_id) REFERENCES videos (id)
      )
    ''');

    // Create indexes for better performance
    await db.execute('CREATE INDEX idx_videos_folder_id ON videos(folder_id)');
    await db.execute('CREATE INDEX idx_videos_date_added ON videos(date_added)');
    await db.execute('CREATE INDEX idx_videos_last_watched ON videos(last_watched)');
    await db.execute('CREATE INDEX idx_compression_queue_status ON compression_queue(status)');

    developer.log('Database tables created successfully');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database migrations here
    developer.log('Database upgraded from version $oldVersion to $newVersion');
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
