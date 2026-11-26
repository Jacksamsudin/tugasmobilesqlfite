import 'package:flutter_application_1/data/database/db_helper.dart';
import 'package:flutter_application_1/model/barang.dart';

class BarangDao {
  final DbHelper _dbHelper;

  BarangDao({required DbHelper dbHelper}) : _dbHelper = dbHelper;

  static const _table = DbHelper.tableBarang;

  // Mengambil semua data barang
  Future<List<Barang>> getAll() async {
    final db = await _dbHelper.database;
    final result = await db.query(_table);

    return result.map((e) => Barang.fromMap(e)).toList();
  }

  // Menambahkan barang
  Future<int> insertBarang(Barang barang) async {
    final db = await _dbHelper.database;
    return await db.insert(_table, barang.toMap());
  }

  // Mengubah barang
  Future<int> updateBarang(Barang barang) async {
    final db = await _dbHelper.database;

    return await db.update(
      _table,
      barang.toMap(),
      where: 'id = ?',
      whereArgs: [barang.id],
    );
  }

  // Menghapus barang
  Future<int> deleteBarang(int id) async {
    final db = await _dbHelper.database;

    return await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
