import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // Gunakan getApplicationDocumentsDirectory untuk path yang benar
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'absen_siswa.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // ==== CREATE TABLES ====
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE guru (
        id_guru INTEGER PRIMARY KEY AUTOINCREMENT,
        nip TEXT UNIQUE NOT NULL,
        nama_lengkap TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        no_hp TEXT,
        role TEXT DEFAULT 'guru',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    await db.execute('''
      CREATE TABLE kelas (
        id_kelas INTEGER PRIMARY KEY AUTOINCREMENT,
        nama_kelas TEXT NOT NULL,
        tingkat TEXT NOT NULL,
        jurusan TEXT,
        wali_kelas_id INTEGER,
        tahun_ajaran TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (wali_kelas_id) REFERENCES guru (id_guru)
      )
    ''');

    await db.execute('''
      CREATE TABLE siswa (
        id_siswa INTEGER PRIMARY KEY AUTOINCREMENT,
        nis TEXT UNIQUE NOT NULL,
        nama_lengkap TEXT NOT NULL,
        kelas_id INTEGER NOT NULL,
        jenis_kelamin TEXT CHECK(jenis_kelamin IN ('L', 'P')),
        tanggal_lahir TEXT,
        alamat TEXT,
        no_hp TEXT,
        foto_wajah TEXT,
        face_encoding TEXT,
        status TEXT DEFAULT 'aktif',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (kelas_id) REFERENCES kelas (id_kelas)
      )
    ''');

    await db.execute('''
      CREATE TABLE absen (
        id_absen INTEGER PRIMARY KEY AUTOINCREMENT,
        siswa_id INTEGER NOT NULL,
        tanggal TEXT NOT NULL,
        waktu_datang TEXT NOT NULL,
        waktu_pulang TEXT,
        status TEXT CHECK(status IN ('hadir', 'izin', 'sakit', 'alpha')) DEFAULT 'hadir',
        keterangan TEXT,
        foto_absen TEXT,
        face_match REAL,
        metode TEXT DEFAULT 'wajah',
        latitude REAL,
        longitude REAL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (siswa_id) REFERENCES siswa (id_siswa),
        UNIQUE(siswa_id, tanggal) -- Satu siswa satu absen per hari
      )
    ''');

    await db.execute('''
      CREATE TABLE jadwal (
        id_jadwal INTEGER PRIMARY KEY AUTOINCREMENT,
        kelas_id INTEGER NOT NULL,
        hari TEXT CHECK(hari IN ('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu')),
        jam_mulai TEXT NOT NULL,
        jam_selesai TEXT NOT NULL,
        mata_pelajaran TEXT NOT NULL,
        guru_id INTEGER,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (kelas_id) REFERENCES kelas (id_kelas),
        FOREIGN KEY (guru_id) REFERENCES guru (id_guru)
      )
    ''');

    await db.execute('''
      CREATE TABLE log_aktivitas (
        id_log INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        user_type TEXT CHECK(user_type IN ('guru', 'siswa')),
        aktivitas TEXT NOT NULL,
        detail TEXT,
        ip_address TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // ===== INSERT DATA DUMMY (untuk testing) =====
    await _insertDummyData(db);
  }

  // ==== UPGRADE DATABASE ====
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Tambah migrasi jika ada perubahan tabel
    }
  }

  // ==== DATA DUMMY ====
  Future<void> _insertDummyData(Database db) async {
    // Insert guru dummy
    await db.insert('guru', {
      'nip': '19850012022001',
      'nama_lengkap': 'Budi Santoso, S.Pd',
      'email': 'budi@sekolah.com',
      'password': 'password123', // Seharusnya di-hash
      'no_hp': '081234567890',
      'role': 'admin'
    });

    // Insert kelas dummy
    await db.insert('kelas', {
      'nama_kelas': 'X IPA 1',
      'tingkat': 'X',
      'jurusan': 'IPA',
      'wali_kelas_id': 1,
      'tahun_ajaran': '2024/2025'
    });

    // Insert siswa dummy
    await db.insert('siswa', {
      'nis': '12001',
      'nama_lengkap': 'Andi Pratama',
      'kelas_id': 1,
      'jenis_kelamin': 'L',
      'tanggal_lahir': '2008-05-15',
      'alamat': 'Jl. Merdeka No. 123',
      'no_hp': '081234567891',
      'status': 'aktif'
    });

    await db.insert('siswa', {
      'nis': '12002',
      'nama_lengkap': 'Siti Rahayu',
      'kelas_id': 1,
      'jenis_kelamin': 'P',
      'tanggal_lahir': '2008-08-20',
      'alamat': 'Jl. Sudirman No. 45',
      'no_hp': '081234567892',
      'status': 'aktif'
    });

    // Insert jadwal dummy
    await db.insert('jadwal', {
      'kelas_id': 1,
      'hari': 'Senin',
      'jam_mulai': '07:00',
      'jam_selesai': '08:30',
      'mata_pelajaran': 'Matematika',
      'guru_id': 1
    });
  }

  // ==== CLOSE DATABASE ====
  Future<void> close() async {
    final db = await database;
    db.close();
  }
}