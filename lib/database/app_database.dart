import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB("app.db");
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute("PRAGMA foreign_keys = ON");
      },
      onCreate: _createDB,
      onOpen: (db) async {
        await Future.delayed(const Duration(milliseconds: 30));
      },
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE disciplinas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        sigla TEXT NOT NULL,
        creditos INTEGER NOT NULL,
        aulas INTEGER NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE faltas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        data TEXT NOT NULL,
        periodosFaltados INTEGER NOT NULL,
        disciplinaID INTEGER NOT NULL,
        
        FOREIGN KEY (disciplinaID)
          REFERENCES disciplinas(id)
          ON DELETE CASCADE
      );
    ''');
  }

  Future close() async {
    final db = _database;
    if (db != null) await db.close();
  }
}
