class Kelas {
  int? idKelas;
  String namaKelas;
  String tingkat;
  String? jurusan;
  int? waliKelasId;
  String tahunAjaran;
  String? createdAt;

  Kelas({
    this.idKelas,
    required this.namaKelas,
    required this.tingkat,
    this.jurusan,
    this.waliKelasId,
    required this.tahunAjaran,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_kelas': idKelas,
      'nama_kelas': namaKelas,
      'tingkat': tingkat,
      'jurusan': jurusan,
      'wali_kelas_id': waliKelasId,
      'tahun_ajaran': tahunAjaran,
    };
  }

  factory Kelas.fromMap(Map<String, dynamic> map) {
    return Kelas(
      idKelas: map['id_kelas'],
      namaKelas: map['nama_kelas'] ?? '',
      tingkat: map['tingkat'] ?? '',
      jurusan: map['jurusan'],
      waliKelasId: map['wali_kelas_id'],
      tahunAjaran: map['tahun_ajaran'] ?? '',
      createdAt: map['created_at'],
    );
  }
}