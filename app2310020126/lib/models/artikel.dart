class Artikel {
  // 1. DEKLARASI VARIABEL
  final int? id;
  final int idArtikel;
  final String judul;
  final String tanggalUpload; 
  final String penulis;
  final int jumlahViews;
  final String pupuk;
  final double jumlah;
  final String tanggal; 

  Artikel({
    // 2. CONSTRUCTOR (Pembuat Object)
    this.id,
    required this.idArtikel,
    required this.judul,
    required this.tanggalUpload,
    required this.penulis,
    required this.jumlahViews,
    required this.pupuk,
    required this.jumlah,
    required this.tanggal,
  });

  // 3. FROM JSON (Terima Data dari Server)
  // Mengubah format JSON server menjadi Object Flutter
  factory Artikel.fromJson(Map<String, dynamic> json) {
    return Artikel(
      id: json['id'],
      idArtikel: int.parse(json['id_artikel'].toString()),
      judul: json['judul'] ?? '',
      tanggalUpload: json['tanggal_upload'] ?? '',
      penulis: json['penulis'] ?? '',
      jumlahViews: int.parse(json['jumlah_views'].toString()),

      // Mapping field baru (Pastikan nama kolom di database sama)
      pupuk: json['pupuk'] ?? '',
      // Parsing Double yang aman
      jumlah: double.tryParse(json['jumlah'].toString()) ?? 0.0,
      tanggal: json['tanggal'] ?? '',
    );
  }
  // 4. TO JSON (Kirim Data ke Server)
  // Mengubah Object Flutter menjadi JSON untuk disimpan
  Map<String, dynamic> toJson() {
    return {
      'id_artikel': idArtikel,
      'judul': judul,
      'tanggal_upload': tanggalUpload,
      'penulis': penulis,
      'jumlah_views': jumlahViews,
      'pupuk': pupuk,
      'jumlah': jumlah,
      'tanggal': tanggal,
    };
  }
}
