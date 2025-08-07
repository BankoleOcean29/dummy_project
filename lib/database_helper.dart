import 'package:dummy_project/person.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'people.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE people (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            password TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertPerson(Person person) async {
    final db = await database;
    return await db.insert('people', person.toMap());
  }

  Future<List<Person>> getPeople() async {
    final db = await database;
    final maps = await db.query('people');
    return maps.map((map) => Person.fromMap(map)).toList();
  }
}

