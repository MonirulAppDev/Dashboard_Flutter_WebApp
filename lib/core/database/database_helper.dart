import 'dart:io';
import 'package:flutter/foundation.dart';

import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (kIsWeb) {
      var factory = databaseFactoryFfiWeb;
      return await factory.openDatabase('dashboard.db');
    } else if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      var factory = databaseFactoryFfi;
      String path = join(await factory.getDatabasesPath(), 'dashboard.db');
      return await factory.openDatabase(path);
    } else {
      String path = join(await getDatabasesPath(), 'dashboard.db');
      return await openDatabase(path, version: 1, onCreate: _onCreate);
    }
  }

  Future _onCreate(Database db, int version) async {
    // We will populate this from JSON if empty in the data source implementation
    await db.execute('''
      CREATE TABLE stats (
        id INTEGER PRIMARY KEY,
        activeUsers INTEGER,
        totalActiveUsers INTEGER,
        questionsAnswered INTEGER,
        avSessionLength TEXT,
        startingKnowledge REAL,
        currentKnowledge REAL,
        knowledgeGain REAL,
        knowledgeGainPoints TEXT
      )
    ''');
  }
}
