class Absen {
  int? idAbsen;
  int siswaId;
  String tanggal;
  String waktuDatang;
  String? waktuPulang;
  String status;
  String? keterangan;
  String? fotoAbsen;
  double? faceMatch;
  String metode;
  double? latitude;
  double? longitude;
  String? createdAt;

  Absen({
    this.idAbsen,
    required this.siswaId,
    required this.tanggal,
    required this.waktuDatang,
    this.waktuPulang,
    this.status = 'hadir',
    this.keterangan,
    this.fotoAbsen,
    this.faceMatch,
    this.metode = 'wajah',
    this.latitude,
    this.longitude,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_absen': idAbsen,
      'siswa_id': siswaId,
      'tanggal': tanggal,
      'waktu_datang': waktuDatang,
      'waktu_pulang': waktuPulang,
      'status': status,
      'keterangan': keterangan,
      'foto_absen': fotoAbsen,
      'face_match': faceMatch,
      'metode': metode,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory Absen.fromMap(Map<String, dynamic> map) {
    return Absen(
      idAbsen: map['id_absen'],
      siswaId: map['siswa_id'] ?? 0,
      tanggal: map['tanggal'] ?? '',
      waktuDatang: map['waktu_datang'] ?? '',
      waktuPulang: map['waktu_pulang'],
      status: map['status'] ?? 'hadir',
      keterangan: map['keterangan'],
      fotoAbsen: map['foto_absen'],
      faceMatch: map['face_match']?.toDouble(),
      metode: map['metode'] ?? 'wajah',
      latitude: map['latitude']?.toDouble(),
      longitude: map['longitude']?.toDouble(),
      createdAt: map['created_at'],
    );
  }
}