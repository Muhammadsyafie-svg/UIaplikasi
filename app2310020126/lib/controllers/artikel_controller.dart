import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/artikel.dart';

class ArtikelController extends GetxController {
  var artikelList = <Artikel>[].obs;
  var isLoading = true.obs;

  // GUNAKAN 127.0.0.1 AGAR BISA DI BROWSER
  final String apiUrl = 'http://service2310020126.test/api/artikels';

  @override
  void onInit() {
    super.onInit();
    fetchArtikel();
  }

  // GET (Mengambil Data dari server)
  Future<void> fetchArtikel() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final dynamic jsonResponse = json.decode(response.body);
        List<dynamic> data;

        if (jsonResponse is Map<String, dynamic> &&
            jsonResponse.containsKey('data')) {
          data = jsonResponse['data'];
        } else {
          data = jsonResponse;
        }

        artikelList.value = data.map((item) => Artikel.fromJson(item)).toList();
      } else {
        print("Gagal ambil data: ${response.body}");
      }
    } catch (e) {
      print("Error Fetch: $e");
    } finally {
      isLoading(false);
    }
  }

  // POST (Tambah Data)
  Future<void> addArtikel(Artikel artikel) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(artikel.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        fetchArtikel();
        Get.back();
        Get.snackbar("Sukses", "Artikel berhasil ditambahkan");
      } else {
        Get.snackbar("Error", "Gagal server: ${response.body}");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    }
  }

  // PUT (Update Data)
  Future<void> updateArtikel(int id, Artikel artikel) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(artikel.toJson()),
      );

      if (response.statusCode == 200) {
        fetchArtikel();
        Get.back();
        Get.snackbar("Sukses", "Artikel berhasil diupdate");
      } else {
        Get.snackbar("Error", "Gagal update: ${response.body}");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    }
  }

  // DELETE(Menghapus Data)
  Future<void> deleteArtikel(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 200) {
        fetchArtikel();
        Get.snackbar("Sukses", "Artikel berhasil dihapus");
      } else {
        Get.snackbar("Error", "Gagal menghapus");
      }
    } catch (e) {
      print("Error Delete: $e");
    }
  }
}
