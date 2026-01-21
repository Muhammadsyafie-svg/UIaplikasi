import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Pastikan baris ini sesuai dengan nama file di folder views kamu
import 'views/wisataview.dart';
import 'views/tambah_wisata_view.dart';
import 'views/ubahwisata.dart';

import 'views/artikel_view.dart';
import 'views/tambah_artikel.dart';
import 'views/ubah_artikel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Wisata',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Memanggil halaman WisataView yang ada di file wisataview.dart
      home: ArtikelView(),
    );
  }
}
