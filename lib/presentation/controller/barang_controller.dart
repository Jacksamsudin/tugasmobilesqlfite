import 'package:get/get.dart';
import 'package:flutter_application_1/data/repo/barang_repo.dart';
import 'package:flutter_application_1/model/barang.dart';

class BarangContoller extends GetxController {
  final BarangRepo repo;
  BarangContoller({required this.repo});

  final listBarang = <Barang>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBarang();
  }

  Future<void> loadBarang() async {
    listBarang.assignAll(await repo.getAll());
  }

  Future<void> addBarang(Barang barang) async {
    await repo.insert(barang);
    await loadBarang();
  }

  Future<void> updateBarang(Barang barang) async {
    await repo.update(barang);
    await loadBarang();
  }

  Future<void> deleteBarang(int id) async {
    await repo.delete(id);
    await loadBarang();
  }
}
