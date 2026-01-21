import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/wisata.dart';

class WisataController extends GetxController {
  var wisataList = <Wisata>[].obs;
  var isLoading = true.obs;

  // GANTI URL INI SESUAI IP SERVER LARAVEL KAMU
  final String apiUrl = 'http://service2310020126.test/api/wisatas';

  @override
  void onInit() {
    super.onInit();
    fetchWisata();
  }

  // 1. AMBIL DATA (GET)
  Future<void> fetchWisata() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        wisataList.value = data.map((item) => Wisata.fromJson(item)).toList();
      } else {
        print("Gagal ambil data: ${response.body}");
      }
    } catch (e) {
      print("Error Fetch: $e");
    } finally {
      isLoading(false);
    }
  }

  // 2. TAMBAH DATA (POST)
  Future<void> addWisata(Wisata wisata) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(wisata.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        fetchWisata(); // Refresh data
        Get.back();
        Get.snackbar("Sukses", "Data Wisata berhasil ditambahkan");
      } else {
        Get.snackbar("Error", "Gagal server: ${response.body}");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    }
  }

  // 3. HAPUS DATA (DELETE)
  Future<void> deleteWisata(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 200) {
        fetchWisata();
        Get.snackbar("Sukses", "Data berhasil dihapus");
      }
    } catch (e) {
      print("Error Delete: $e");
    }
  }

  // 4. UPDATE DATA (PUT)
  Future<void> updateWisata(int id, Wisata wisata) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(wisata.toJson()),
      );

      if (response.statusCode == 200) {
        fetchWisata(); // Refresh data
        Get.back();
        Get.snackbar("Sukses", "Data Wisata berhasil diubah");
      } else {
        Get.snackbar("Error", "Gagal update: ${response.body}");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    }
  }
}
