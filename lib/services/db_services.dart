import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:noteapp/models/note.dart';

class DatabaseServices {
  DatabaseServices._internal();
  static final DatabaseServices _instance = DatabaseServices._internal();
  static Database? _database;

  factory DatabaseServices() => _instance;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'notes.db');

    return await openDatabase(path, version: 1, onCreate: _createDb);
  }

  Future<void> _createDb(Database db, int version) async {
    await db.execute('''
CREATE TABLE notes(
id INTEGER PRIMARY KEY AUTOINCREMENT,
title TEXT,
content TEXT,
dateTime TEXT
)
''');
  }

  Future<void> insertNote(Note note) async {
    final db = await database;

    await db.insert(
      'notes',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateNote(Note note) async {
    final db = await database;

    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> deleteNote(Note note) async {
    final db = await database;

    await db.delete('notes', where: 'id = ?', whereArgs: [note.id]);
  }

  Future<List<Note>> readNote() async {
    final db = await database;

    final List<Map<String, dynamic>> mapContains = await db.query('notes');

    return List.generate(mapContains.length, (i) {
      return Note.fromMap(mapContains[i]);
    });
  }
}
