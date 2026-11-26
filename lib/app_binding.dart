import 'package:get/get.dart';
import 'package:flutter_application_1/data/dao/barang_dao.dart';
import 'package:flutter_application_1/data/database/db_helper.dart';
import 'package:flutter_application_1/data/repo/barang_repo.dart';
import 'package:flutter_application_1/presentation/controller/barang_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DbHelper>(DbHelper());
    Get.put<BarangDao>(BarangDao(dbHelper: Get.find<DbHelper>()));
    Get.put<BarangRepo>(BarangRepoImpl(dao: Get.find<BarangDao>()));
    Get.put<BarangContoller>(BarangContoller(repo: Get.find<BarangRepo>()));
  }
}
