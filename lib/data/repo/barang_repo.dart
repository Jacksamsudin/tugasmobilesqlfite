import 'package:flutter_application_1/data/dao/barang_dao.dart';
import 'package:flutter_application_1/model/barang.dart';

abstract class BarangRepo {
  Future<List<Barang>> getAll();
  Future<int> insert(Barang barang);
  Future<int> update(Barang barang);
  Future<int> delete(int id);
}

class BarangRepoImpl implements BarangRepo {
  final BarangDao dao;

  BarangRepoImpl({required this.dao});

  @override
  Future<List<Barang>> getAll() {
    return dao.getAll();
  }

  @override
  Future<int> insert(Barang barang) {
    return dao.insertBarang(barang);
  }

  @override
  Future<int> update(Barang barang) {
    return dao.updateBarang(barang);
  }

  @override
  Future<int> delete(int id) {
    return dao.deleteBarang(id);
  }
}
