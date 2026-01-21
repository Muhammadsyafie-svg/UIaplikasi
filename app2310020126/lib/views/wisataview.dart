import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/wisata_controller.dart';
import 'tambah_wisata_view.dart';
import 'ubahwisata.dart';

class WisataView extends StatelessWidget {
  final WisataController controller = Get.put(WisataController());

  WisataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Destinasi Wisata"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.wisataList.isEmpty) {
          return const Center(child: Text("Belum ada data wisata"));
        }

        return ListView.builder(
          itemCount: controller.wisataList.length,
          itemBuilder: (context, index) {
            final wisata = controller.wisataList[index];
            return Card(
              margin: const EdgeInsets.all(10),
              elevation: 4,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue[100],
                  child: const Icon(Icons.landscape, color: Colors.blue),
                ),
                title: Text(
                  wisata.namaDestinasi,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("ID: ${wisata.idWisata}"),
                    Text(
                      wisata.deskripsiWisata,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                // --- PERBAIKAN DI SINI ---
                // Menggunakan Row dengan mainAxisSize.min agar tombol tidak melebar
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 1. TOMBOL EDIT (UPDATE)
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () {
                        // Navigasi ke halaman ubah
                        Get.to(() => UbahWisataView(wisata: wisata));
                      },
                    ),
                    // 2. TOMBOL HAPUS (DELETE)
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        Get.defaultDialog(
                          title: "Hapus",
                          middleText: "Hapus ${wisata.namaDestinasi}?",
                          textConfirm: "Ya",
                          textCancel: "Batal",
                          confirmTextColor: Colors.white,
                          onConfirm: () {
                            if (wisata.id != null) {
                              controller.deleteWisata(wisata.id!);
                            }
                            Get.back();
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => TambahWisataView()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
