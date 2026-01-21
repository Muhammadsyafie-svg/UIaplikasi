import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/wisata_controller.dart';
import '../models/wisata.dart';

class TambahWisataView extends StatelessWidget {
  // Menggunakan Get.find karena controller sudah dipasang di halaman sebelumnya
  final WisataController controller = Get.find<WisataController>();

  final TextEditingController idWisataController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();
  final TextEditingController fotoController = TextEditingController();

  TambahWisataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Wisata Baru")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: idWisataController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ID Wisata (Angka)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Destinasi",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: deskripsiController,
              decoration: const InputDecoration(
                labelText: "Deskripsi Singkat",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: fotoController,
              decoration: const InputDecoration(
                labelText: "Nama File Foto (Opsional)",
                hintText: "contoh: pantai.jpg",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  if (idWisataController.text.isEmpty ||
                      namaController.text.isEmpty) {
                    Get.snackbar(
                      "Error",
                      "ID dan Nama wajib diisi",
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                    return;
                  }

                  // PERBAIKAN: Menggunakan nama parameter yang sesuai Model (idWisata, namaDestinasi)
                  final wisata = Wisata(
                    idWisata: int.parse(idWisataController.text),
                    namaDestinasi: namaController.text,
                    deskripsiWisata: deskripsiController.text,
                    foto: fotoController.text,
                    video: null,
                  );

                  controller.addWisata(wisata);
                },
                child: const Text(
                  "Simpan Data",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
