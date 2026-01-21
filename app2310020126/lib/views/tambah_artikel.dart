import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/artikel_controller.dart';
import '../models/artikel.dart';

class TambahArtikelView extends StatelessWidget {
  // 1. MENCARI CONTROLLER (DEPENDENCY INJECTION)
  // Get.find() digunakan untuk mencari instance ArtikelController yang sudah dibuat sebelumnya
  // di halaman ArtikelView. Kita tidak perlu 'Get.put' lagi agar hemat memori
  final ArtikelController controller = Get.find();

  // 2. TEXT CONTROLLERS
  // Variabel ini bertugas "memegang" teks yang diketik oleh pengguna di setiap kolom input.

  final TextEditingController idArtikelC = TextEditingController();
  final TextEditingController judulC = TextEditingController();
  final TextEditingController tanggalUploadC = TextEditingController();
  final TextEditingController penulisC = TextEditingController();
  final TextEditingController viewsC = TextEditingController();
  final TextEditingController pupukC = TextEditingController();
  final TextEditingController jumlahC = TextEditingController();
  final TextEditingController tanggalC = TextEditingController();

  TambahArtikelView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Artikel Baru")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // --- Field ---
            TextField(
              controller: idArtikelC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ID Artikel (Angka)",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: judulC,
              decoration: const InputDecoration(labelText: "Judul Artikel"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tanggalUploadC,
              decoration: const InputDecoration(
                labelText: "Tanggal Upload (YYYY-MM-DD)",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: penulisC,
              decoration: const InputDecoration(labelText: "Penulis"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: viewsC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Jumlah Views (Angka)",
              ),
            ),

            const Divider(thickness: 2),
            const Text(
              "Data Tambahan (Pupuk)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: pupukC,
              decoration: const InputDecoration(
                labelText: "Jenis Pupuk (String)",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: jumlahC,
              // Keyboard khusus angka desimal
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Jumlah (Double/Desimal)",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tanggalC,
              decoration: const InputDecoration(labelText: "Tanggal (String)"),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // 4. VALIDASI SEDERHANA
                  // Mencegah pengiriman data jika judul kosong
                  if (judulC.text.isEmpty) {
                    Get.snackbar("Error", "Judul wajib diisi");
                    return;
                  }
                  // 5. MEMBUNGKUS DATA (WRAPPING DATA)
                  // Mengambil teks dari controller dan mengubahnya menjadi Objek Artikel.
                  final data = Artikel(
                    idArtikel: int.tryParse(idArtikelC.text) ?? 0,
                    judul: judulC.text,
                    tanggalUpload: tanggalUploadC.text,
                    penulis: penulisC.text,
                    jumlahViews: int.tryParse(viewsC.text) ?? 0,
                    // Data Baru
                    pupuk: pupukC.text,
                    jumlah: double.tryParse(jumlahC.text) ?? 0.0,
                    tanggal: tanggalC.text,
                  );
                  // Memanggil fungsi addArtikel di controller untuk dikirim ke API Laravel
                  controller.addArtikel(data);
                },
                child: const Text("Simpan Data"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
