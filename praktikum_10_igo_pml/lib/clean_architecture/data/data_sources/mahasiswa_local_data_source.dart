import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/data/data_sources/mahasiswa_data_source.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/data/models/mahasiswa_model.dart';

abstract class MahasiswaLocalDataSource implements MahasiswaDataSource {}

class MahasiswaLocalDataSourceImpl implements MahasiswaLocalDataSource {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'mahasiswa.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE mahasiswa(
            nim TEXT PRIMARY KEY,
            nama TEXT,
            email TEXT,
            prodi TEXT,
            semester INTEGER,
            nomor_hp TEXT,
            alamat TEXT,
            ipk REAL
          )
        ''');
      },
    );
  }

  @override
  Future<List<MahasiswaModel>> getAllMahasiswa() async {
    final db = await database;
    final result = await db.query('mahasiswa');

    return result.map((m) => MahasiswaModel.fromJson(m)).toList();
  }

  @override
  Future<List<MahasiswaModel>> searchMahasiswa(String query) async {
    final db = await database;
    final result = await db.query(
      'mahasiswa',
      where: 'nim LIKE ? OR nama LIKE ? OR prodi LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );

    return result.map((m) => MahasiswaModel.fromJson(m)).toList();
  }

  @override
  Future<void> addMahasiswa(MahasiswaModel mahasiswa) async {
    final db = await database;
    await db.insert(
      'mahasiswa',
      mahasiswa.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateMahasiswa(String nim, MahasiswaModel mahasiswa) async {
    final db = await database;
    await db.update(
      'mahasiswa',
      mahasiswa.toJson(),
      where: 'nim = ?',
      whereArgs: [nim],
    );
  }

  @override
  Future<void> deleteMahasiswa(String nim) async {
    final db = await database;
    await db.delete('mahasiswa', where: 'nim = ?', whereArgs: [nim]);
  }
}
