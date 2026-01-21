class Wisata {
  final int? id;
  // Perhatikan penulisan huruf besar/kecil variabel ini:
  final int idWisata;
  final String namaDestinasi;
  final String deskripsiWisata;
  final String? foto;
  final String? video;

  Wisata({
    this.id,
    required this.idWisata, // Harus sama dengan nama variabel di atas
    required this.namaDestinasi, // Harus sama
    required this.deskripsiWisata, // Harus sama
    this.foto,
    this.video,
  });

  factory Wisata.fromJson(Map<String, dynamic> json) {
    return Wisata(
      id: json['id'],
      // Mapping dari JSON database (snake_case) ke Variabel Flutter (camelCase)
      idWisata: int.parse(json['id_wisata'].toString()),
      namaDestinasi: json['nama_destinasi'] ?? '',
      deskripsiWisata: json['deskripsi_wisata'] ?? '',
      foto: json['foto'],
      video: json['video'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_wisata': idWisata,
      'nama_destinasi': namaDestinasi,
      'deskripsi_wisata': deskripsiWisata,
      'foto': foto,
      'video': video,
    };
  }
}
