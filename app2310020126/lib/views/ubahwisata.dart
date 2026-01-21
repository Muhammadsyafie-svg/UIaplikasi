import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/wisata_controller.dart';
import '../models/wisata.dart';

class UbahWisataView extends StatefulWidget {
  final Wisata wisata; // Menerima data yang mau diedit
  const UbahWisataView({super.key, required this.wisata});

  @override
  State<UbahWisataView> createState() => _UbahWisataViewState();
}

class _UbahWisataViewState extends State<UbahWisataView> {
  final WisataController controller = Get.find();

  late TextEditingController idWisataController;
  late TextEditingController namaController;
  late TextEditingController deskripsiController;
  late TextEditingController fotoController;

  @override
  void initState() {
    super.initState();
    // Isi form dengan data lama
    idWisataController = TextEditingController(
      text: widget.wisata.idWisata.toString(),
    );
    namaController = TextEditingController(text: widget.wisata.namaDestinasi);
    deskripsiController = TextEditingController(
      text: widget.wisata.deskripsiWisata,
    );
    fotoController = TextEditingController(text: widget.wisata.foto ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Data Wisata")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: idWisataController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "ID Wisata"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama Destinasi"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: deskripsiController,
              decoration: const InputDecoration(labelText: "Deskripsi"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: fotoController,
              decoration: const InputDecoration(labelText: "Nama File Foto"),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  // Membuat object baru dengan data yang diedit
                  final updatedWisata = Wisata(
                    id: widget.wisata.id, // ID database tetap
                    idWisata: int.parse(idWisataController.text),
                    namaDestinasi: namaController.text,
                    deskripsiWisata: deskripsiController.text,
                    foto: fotoController.text,
                    video: widget.wisata.video, // Video biarkan tetap
                  );

                  // Panggil fungsi update di controller
                  controller.updateWisata(widget.wisata.id!, updatedWisata);
                },
                child: const Text(
                  "Simpan Perubahan",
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
