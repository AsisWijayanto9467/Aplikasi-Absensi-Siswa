class Guru {
  int? idGuru;
  String nip;
  String namaLengkap;
  String email;
  String password;
  String? noHp;
  String role;
  String? createdAt;

  Guru({
    this.idGuru,
    required this.nip,
    required this.namaLengkap,
    required this.email,
    required this.password,
    this.noHp,
    this.role = 'guru',
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_guru': idGuru,
      'nip': nip,
      'nama_lengkap': namaLengkap,
      'email': email,
      'password': password,
      'no_hp': noHp,
      'role': role,
    };
  }

  factory Guru.fromMap(Map<String, dynamic> map) {
    return Guru(
      idGuru: map['id_guru'],
      nip: map['nip'] ?? '',
      namaLengkap: map['nama_lengkap'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      noHp: map['no_hp'],
      role: map['role'] ?? 'guru',
      createdAt: map['created_at'],
    );
  }
}