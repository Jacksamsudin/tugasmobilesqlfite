import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/presentation/controller/barang_controller.dart';
import 'package:flutter_application_1/model/barang.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangContoller>();

    return Scaffold(
      appBar: AppBar(title: const Text("Barang Home")),

      // TOMBOL TAMBAH (baru)
      floatingActionButton: FloatingActionButton(
        onPressed: () => tambahBarang(context, controller),
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Daftar Barang",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.listBarang.isEmpty) {
                return const Center(child: Text("Belum ada data"));
              }

              return ListView.builder(
                itemCount: controller.listBarang.length,
                itemBuilder: (context, index) {
                  final barang = controller.listBarang[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),

                    child: ListTile(
                      title: Text(barang.nama),

                      subtitle: Text("Harga: ${barang.harga}"),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TOMBOL UPDATE
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () {
                              editBarang(context, controller, barang);
                            },
                          ),

                          // TOMBOL DELETE
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              hapusBarang(context, controller, barang);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // TAMBAH BARANG (baru)
  void tambahBarang(BuildContext context, BarangContoller controller) {
    final namaController = TextEditingController();
    final hargaController = TextEditingController();
    final stokController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Tambah Barang"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: "Nama Barang",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Harga Barang",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: stokController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Stok Barang",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),

            ElevatedButton(
              onPressed: () async {
                final nama = namaController.text.trim();
                final harga = int.tryParse(hargaController.text);
                final stok = int.tryParse(stokController.text);

                if (nama.isEmpty || harga == null || stok == null) {
                  Get.snackbar(
                    "Error",
                    "Semua field harus diisi dengan benar",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                  return;
                }

                await controller.addBarang(
                  Barang(nama: nama, harga: harga, stok: stok),
                );

                if (context.mounted) Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  void editBarang(
    BuildContext context,
    BarangContoller controller,
    Barang barang,
  ) {
    final namaController = TextEditingController(text: barang.nama);

    final hargaController = TextEditingController(
      text: barang.harga.toString(),
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Update Barang"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: "Nama Barang",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Harga Barang",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),

            ElevatedButton(
              onPressed: () async {
                final nama = namaController.text.trim();
                final harga = int.tryParse(hargaController.text);

                if (nama.isEmpty || harga == null) {
                  Get.snackbar(
                    "Error",
                    "Nama dan harga harus diisi dengan benar",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                  return;
                }

                final barangUpdate = Barang(
                  id: barang.id,
                  nama: nama,
                  harga: harga,
                  stok: barang.stok,
                );

                await controller.updateBarang(barangUpdate);

                if (context.mounted) Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  void hapusBarang(
    BuildContext context,
    BarangContoller controller,
    Barang barang,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Hapus Barang"),

          content: Text("Apakah kamu yakin ingin menghapus ${barang.nama}?"),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              onPressed: () async {
                await controller.deleteBarang(barang.id!);

                if (context.mounted) Navigator.pop(context);
              },

              child: const Text("Hapus"),
            ),
          ],
        );
      },
    );
  }
}
