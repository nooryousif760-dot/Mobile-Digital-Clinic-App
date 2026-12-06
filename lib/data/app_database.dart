import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../core/models.dart';

class AppDatabase {
  AppDatabase._();

  static final instance = AppDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    return initialize();
  }

  Future<Database> initialize() async {
    if (_database != null) return _database!;
    final root = await getDatabasesPath();
    _database = await openDatabase(
      p.join(root, 'mobile_digital_clinic.db'),
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: _createSchema,
    );
    await _seed(_database!);
    return _database!;
  }

  Future<void> _createSchema(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        full_name TEXT NOT NULL,
        phone TEXT UNIQUE,
        email TEXT UNIQUE,
        password_hash TEXT,
        role TEXT NOT NULL,
        language TEXT NOT NULL DEFAULT 'ar',
        created_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE patients (
        id TEXT PRIMARY KEY,
        user_id INTEGER,
        name_ar TEXT NOT NULL,
        name_en TEXT NOT NULL,
        phone TEXT NOT NULL,
        birth_date TEXT,
        address TEXT,
        blood_type TEXT,
        allergies TEXT,
        FOREIGN KEY(user_id) REFERENCES users(id)
      )
    ''');
    await db.execute('''
      CREATE TABLE appointments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        patient_id TEXT NOT NULL,
        starts_at TEXT NOT NULL,
        location_ar TEXT NOT NULL,
        location_en TEXT NOT NULL,
        visit_type TEXT DEFAULT 'general',
        status TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        FOREIGN KEY(patient_id) REFERENCES patients(id)
      )
    ''');
    await db.execute('''
      CREATE TABLE medical_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        patient_id TEXT NOT NULL,
        diagnosis TEXT,
        notes TEXT,
        blood_pressure TEXT,
        heart_rate INTEGER,
        temperature REAL,
        oxygen_level INTEGER,
        weight REAL,
        glucose REAL,
        recorded_at TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        FOREIGN KEY(patient_id) REFERENCES patients(id)
      )
    ''');
    await db.execute('''
      CREATE TABLE medications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name_ar TEXT NOT NULL,
        name_en TEXT NOT NULL,
        strength TEXT,
        quantity INTEGER NOT NULL DEFAULT 0,
        low_stock_threshold INTEGER NOT NULL DEFAULT 15
      )
    ''');
    await db.execute('''
      CREATE TABLE prescriptions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        patient_id TEXT NOT NULL,
        medication_id INTEGER,
        medication_name TEXT NOT NULL,
        dosage TEXT NOT NULL,
        duration TEXT,
        instructions TEXT,
        doctor_name TEXT,
        prescribed_at TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        FOREIGN KEY(patient_id) REFERENCES patients(id),
        FOREIGN KEY(medication_id) REFERENCES medications(id)
      )
    ''');
    await db.execute('''
      CREATE TABLE lab_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        patient_id TEXT NOT NULL,
        test_name_ar TEXT NOT NULL,
        test_name_en TEXT NOT NULL,
        result TEXT NOT NULL,
        status TEXT,
        tested_at TEXT NOT NULL,
        FOREIGN KEY(patient_id) REFERENCES patients(id)
      )
    ''');
    await db.execute('''
      CREATE TABLE sync_queue (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        entity_type TEXT NOT NULL,
        entity_id TEXT NOT NULL,
        operation TEXT NOT NULL,
        payload TEXT,
        created_at TEXT NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  Future<void> _seed(Database db) async {
    final count = Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM patients'),
        ) ??
        0;
    if (count > 0) return;
    await db.insert(
      'patients',
      const Patient(
        id: 'MDC-10442',
        nameAr: 'أمينة محمد',
        nameEn: 'Amina Mohammed',
        phone: '0500002841',
      ).toMap(),
    );
    final medicines = [
      ['أملوديبين', 'Amlodipine', '5 mg', 148],
      ['ميتفورمين', 'Metformin', '500 mg', 64],
      ['أموكسيسيلين', 'Amoxicillin', '500 mg', 12],
      ['محلول ملحي', 'Saline Solution', '', 6],
      ['حقن الإنسولين', 'Insulin Injection', '', 0],
    ];
    for (final item in medicines) {
      await db.insert('medications', {
        'name_ar': item[0],
        'name_en': item[1],
        'strength': item[2],
        'quantity': item[3],
      });
    }
  }

  Future<int> addAppointment(Appointment value) async {
    final db = await database;
    final id = await db.insert('appointments', value.toMap()..remove('id'));
    await queueSync('appointment', '$id', 'create');
    return id;
  }

  Future<int> addMedicalRecord(Map<String, Object?> value) async {
    final db = await database;
    final id = await db.insert('medical_records', value);
    await queueSync('medical_record', '$id', 'create');
    return id;
  }

  Future<int> addPrescription(Map<String, Object?> value) async {
    final db = await database;
    final id = await db.insert('prescriptions', value);
    await queueSync('prescription', '$id', 'create');
    return id;
  }

  Future<void> queueSync(
    String entityType,
    String entityId,
    String operation,
  ) async {
    final db = await database;
    await db.insert('sync_queue', {
      'entity_type': entityType,
      'entity_id': entityId,
      'operation': operation,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, Object?>>> medications() async {
    final db = await database;
    return db.query('medications', orderBy: 'quantity DESC');
  }
}
