import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import '../models/audio_item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static sqflite.Database? _database;

  DatabaseHelper._privateConstructor();

  Future<sqflite.Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  final List<AudioItem> initialAudioList = [
    AudioItem(null, "reminiscencias.mp3", "Reminiscencias", "Julio Jaramillo", "reminiscencias.png"),
    AudioItem(null, "allthat.mp3", "All that", "Mayelo", "allthat_colored.jpg"),
    AudioItem(null, "love.mp3", "Love", "Diego", "love_colored.jpg"),
    AudioItem(null, "thejazzpiano.mp3", "Jazz Piano", "Jazira", "thejazzpiano_colored.jpg"),
    AudioItem(null, "billete_grande.mp3", "Billete Grande (En Vivo)", "Fuerza Regida X Edgardo Nuñez", "billete_grande.png"),
    AudioItem(null, "el_sinaloense_y_el_kora.mp3", "El Sinaloense y el Kora", "Banda El Recodo", "el_sinaloense_y_el_kora.png"),
    AudioItem(null, "el24.mp3", "El 24", "Tigrillo Palma", "el24.png"),
    AudioItem(null, "nothing_else.mp3", "Nothing Else Matters", "Metallica", "nothing_else.png"),
    AudioItem(null, "lose_yourself.mp3", "Lose Yourself", "Eminem", "lose_yourself.png"),
  ];

  Future<sqflite.Database> initDB() async {
    String path;

    if (kIsWeb) {
      path = 'playoor.db';
    } else {
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      path = join(documentsDirectory.path, 'playoor.db');
    }

    return await sqflite.databaseFactory.openDatabase(
      path,
      options: sqflite.OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await _createTable(db);
        },
      ),
    );
  }

  Future<void> _createTable(sqflite.Database db) async {
    const String sql = '''
      CREATE TABLE audioitem (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        assetPath TEXT,
        title TEXT,
        artist TEXT,
        imagePath TEXT
      )
    ''';
    await db.execute(sql);
  }

  Future<int> insertAudioItem(AudioItem item) async {
    final db = await database;
    return await db.insert('audioitem', item.toMap());
  }

  Future<bool> tableHasData() async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'audioitem',
      columns: ['COUNT(*)'],
    );

    final int count = (result.first['COUNT(*)'] as int?) ?? 0;
    return count > 0;
  }

  Future<void> insertInitialAudioItems() async {
    if (await tableHasData()) {
      return;
    }
    for (var item in initialAudioList) {
      await insertAudioItem(item);
    }
  }

  Future<List<AudioItem>> getAllAudioItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('audioitem');

    return List.generate(maps.length, (i) {
      return AudioItem.fromMap(maps[i]);
    });
  }
}
