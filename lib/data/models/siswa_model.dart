class Siswa {
  int? idSiswa;
  String nis;
  String namaLengkap;
  int kelasId;
  String? jenisKelamin;
  String? tanggalLahir;
  String? alamat;
  String? noHp;
  String? fotoWajah;
  String? faceEncoding;
  String status;
  String? createdAt;
  String? updatedAt;

  Siswa({
    this.idSiswa,
    required this.nis,
    required this.namaLengkap,
    required this.kelasId,
    this.jenisKelamin,
    this.tanggalLahir,
    this.alamat,
    this.noHp,
    this.fotoWajah,
    this.faceEncoding,
    this.status = 'aktif',
    this.createdAt,
    this.updatedAt,
  });

  // Convert to Map untuk insert/update
  Map<String, dynamic> toMap() {
    return {
      'id_siswa': idSiswa,
      'nis': nis,
      'nama_lengkap': namaLengkap,
      'kelas_id': kelasId,
      'jenis_kelamin': jenisKelamin,
      'tanggal_lahir': tanggalLahir,
      'alamat': alamat,
      'no_hp': noHp,
      'foto_wajah': fotoWajah,
      'face_encoding': faceEncoding,
      'status': status,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }

  // Convert from Map
  factory Siswa.fromMap(Map<String, dynamic> map) {
    return Siswa(
      idSiswa: map['id_siswa'],
      nis: map['nis'] ?? '',
      namaLengkap: map['nama_lengkap'] ?? '',
      kelasId: map['kelas_id'] ?? 0,
      jenisKelamin: map['jenis_kelamin'],
      tanggalLahir: map['tanggal_lahir'],
      alamat: map['alamat'],
      noHp: map['no_hp'],
      fotoWajah: map['foto_wajah'],
      faceEncoding: map['face_encoding'],
      status: map['status'] ?? 'aktif',
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
    );
  }
}