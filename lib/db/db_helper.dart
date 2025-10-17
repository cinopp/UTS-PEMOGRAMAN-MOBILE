import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _db;

  DatabaseService._init();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB('payroll.db');
    return _db!;
  }

  Future<Database> _initDB(String filename) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filename);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE gaji (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT,
        jabatan TEXT,
        gajiPokok REAL,
        tunjangan REAL,
        potongan REAL,
        total REAL
      )
    ''');
  }

  Future<int> tambahData(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('gaji', data);
  }

  Future<List<Map<String, dynamic>>> tampilData() async {
    final db = await instance.database;
    return await db.query('gaji', orderBy: 'id DESC');
  }

  Future<int> ubahData(Map<String, dynamic> data, int id) async {
    final db = await instance.database;
    return await db.update('gaji', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> hapusData(int id) async {
    final db = await instance.database;
    return await db.delete('gaji', where: 'id = ?', whereArgs: [id]);
  }
}
