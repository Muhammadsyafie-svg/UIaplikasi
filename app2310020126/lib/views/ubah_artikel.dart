import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/artikel_controller.dart';
import '../models/artikel.dart';

// Menggunakan StatefulWidget karena kita butuh 'initState'
// untuk mengisi form dengan data awal saat halaman dibuka.
class UbahArtikelView extends StatefulWidget {
  // 1. MENERIMA DATA (PASSING DATA)
  // Variabel 'artikel' ini dikirim dari halaman sebelumnya (ArtikelView).
  // Berisi data lama yang ingin diedit.
  final Artikel artikel;
  const UbahArtikelView({super.key, required this.artikel});

  @override
  State<UbahArtikelView> createState() => _UbahArtikelViewState();
}

class _UbahArtikelViewState extends State<UbahArtikelView> {
  final ArtikelController controller = Get.find();

  // Keyword 'late': Variabel ini belum ada isinya sekarang,
  // tapi kita janji akan mengisinya nanti di dalam fungsi initState.
  late TextEditingController idArtikelC;
  late TextEditingController judulC;
  late TextEditingController tanggalUploadC;
  late TextEditingController penulisC;
  late TextEditingController viewsC;
  late TextEditingController pupukC;
  late TextEditingController jumlahC;
  late TextEditingController tanggalC;

  @override
  void initState() {
    super.initState();
    final a = widget.artikel;
    // 3. MENGISI DATA LAMA KE TEXTFIELD (PRE-FILL)
    // Parameter 'text: ...' berfungsi menampilkan teks awal di kolom input.
    // Kita konversi angka ke string menggunakan .toString() karena TextField hanya menerima teks.
    idArtikelC = TextEditingController(text: a.idArtikel.toString());
    judulC = TextEditingController(text: a.judul);
    tanggalUploadC = TextEditingController(text: a.tanggalUpload);
    penulisC = TextEditingController(text: a.penulis);
    viewsC = TextEditingController(text: a.jumlahViews.toString());
    // Field Baru
    pupukC = TextEditingController(text: a.pupuk);
    jumlahC = TextEditingController(text: a.jumlah.toString());
    tanggalC = TextEditingController(text: a.tanggal);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Artikel")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // --- FORM INPUT ---
            TextField(
              controller: idArtikelC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "ID Artikel"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: judulC,
              decoration: const InputDecoration(labelText: "Judul"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tanggalUploadC,
              decoration: const InputDecoration(labelText: "Tanggal Upload"),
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
              decoration: const InputDecoration(labelText: "Views"),
            ),

            const Divider(),

            TextField(
              controller: pupukC,
              decoration: const InputDecoration(labelText: "Jenis Pupuk"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: jumlahC,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: "Jumlah"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tanggalC,
              decoration: const InputDecoration(labelText: "Tanggal (Baru)"),
            ),

            const SizedBox(height: 20),
            // --- Tombol Simpan Perubahan ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  // 4. MEMBUNGKUS DATA UPDATE
                  // Membuat objek Artikel baru berdasarkan apa yang sudah diedit user.
                  final updatedData = Artikel(
                    id: widget.artikel.id,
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

                  controller.updateArtikel(widget.artikel.id!, updatedData);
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
