import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'notas.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notas (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titulo TEXT NOT NULL,
            contenido TEXT NOT NULL,
            fecha TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertNota(Note note) async {
    final dbClient = await db;
    return await dbClient.insert('notas', note.toMap());
  }

  Future<List<Note>> getNotas() async {
    final dbClient = await db;
    final res = await dbClient.query('notas');
    return res.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> updateNota(Note note) async {
    final dbClient = await db;
    return await dbClient.update(
      'notas',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNota(int id) async {
    final dbClient = await db;
    return await dbClient.delete('notas', where: 'id = ?', whereArgs: [id]);
  }
}
