import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/jadwal.dart';

class DbHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'bimbelku.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE jadwal(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            hari TEXT,
            jam TEXT,
            pelajaran TEXT,
            tempat TEXT,
            pengajar TEXT
          )
        ''');
      },
    );
  }

  // SIMPAN
  Future<int> insertJadwal(Jadwal j) async {
    final dbClient = await db;
    return await dbClient.insert('jadwal', j.toMap());
  }

  // BACA SEMUA
  Future<List<Jadwal>> getAllJadwal() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query('jadwal');
    return maps.map((m) => Jadwal.fromMap(m)).toList();
  }

  // HAPUS
  Future<int> deleteJadwal(int id) async {
    final dbClient = await db;
    return await dbClient.delete('jadwal', where: 'id = ?', whereArgs: [id]);
  }

  // EDIT / UPDATE
  Future<int> updateJadwal(Jadwal j) async {
    final dbClient = await db;
    return await dbClient.update('jadwal', j.toMap(), where: 'id = ?', whereArgs: [j.id]);
  }
}