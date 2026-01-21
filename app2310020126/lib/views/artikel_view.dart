import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/artikel_controller.dart';
import 'tambah_artikel.dart';
import 'ubah_artikel.dart';

class ArtikelView extends StatelessWidget {
  // 1. DEPENDENCY INJECTION (PENTING)
  // Get.put() digunakan untuk membuat instance controller pertama kali.
  // Ini membuat ArtikelController tersedia untuk digunakan di halaman ini.
  final ArtikelController controller = Get.put(ArtikelController());

  ArtikelView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Artikel & Pupuk"),
        actions: [
          // Tombol Refresh di pojok kanan atas
          IconButton(
            icon: const Icon(Icons.refresh),
            // Memanggil fungsi fetchArtikel() di controller untuk ambil data terbaru dari server
            onPressed: () => controller.fetchArtikel(),
          ),
        ],
      ),
      // 2. STATE MANAGEMENT (REACTIVE)
      // Obx() adalah widget pendengar (listener).
      // Setiap kali variabel .obs di dalam controller berubah (misal: list bertambah atau loading selesai),
      // Obx akan otomatis membangun ulang (re-build) tampilan di dalamnya.
      body: Obx(() {
        // Cek apakah sedang loading (sedang mengambil data dari API)
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        // Cek jika data sudah diambil tapi hasilnya kosong
        if (controller.artikelList.isEmpty) {
          return const Center(child: Text("Belum ada data artikel"));
        }
        // 3. MENAMPILKAN LIST DATA
        // ListView.builder digunakan untuk menampilkan daftar yang panjang secara efisien
        return ListView.builder(
          padding: const EdgeInsets.all(10),
          // Mengambil jumlah item sesuai panjang data di controller
          itemCount: controller.artikelList.length,
          itemBuilder: (context, index) {
            final item = controller.artikelList[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              elevation: 3,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green[100],
                  child: const Icon(Icons.article, color: Colors.green),
                ),
                title: Text(
                  item.judul,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Penulis: ${item.penulis}"),
                    const Divider(),
                    // Menampilkan Field Tambahan
                    Text("Pupuk: ${item.pupuk}"),
                    Text("Jumlah: ${item.jumlah}"),
                    Text(
                      "Tanggal: ${item.tanggal}",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // --- TOMBOL EDIT ---
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () =>
                          Get.to(() => UbahArtikelView(artikel: item)),
                    ),
                    // --- TOMBOL HAPUS ---
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        Get.defaultDialog(
                          title: "Hapus",
                          middleText: "Yakin hapus ${item.judul}?",
                          textConfirm: "Ya",
                          textCancel: "Batal",
                          onConfirm: () {
                            if (item.id != null)
                              controller.deleteArtikel(item.id!);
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
        onPressed: () => Get.to(() => TambahArtikelView()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
