import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:project/models/Med_constructer.dart';

class DataBaseServies {
  static Database? _database;

  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;

    _database = await openDatabase(
      join(await getDatabasesPath(), 'medications.db'),
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE medications('
          'id INTEGER PRIMARY KEY, '
          'name TEXT, '
          'notes TEXT, '
          'timesperday INTEGER, '
          'dosage INTEGER, '
          'reminderTime TEXT'
          ')',
        );

        await db.execute(
          'CREATE TABLE medical_records('
          'id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'doctorName TEXT, '
          'specialty TEXT, '
          'phone TEXT, '
          'email TEXT, '
          'diagnosis TEXT, '
          'symptomsStartDate TEXT, '
          'medication TEXT, '
          'dosage TEXT, '
          'stock TEXT'
          ')',
        );
      },
      version: 4,
    );
    return _database!;
  }

  static Future<int> insertMedication(MedConstructer medication) async {
    final db = await getDatabase();
    int id = await db.insert(
      'medications',
      medication.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return id;
  }

  static Future<List<MedConstructer>> getMedications() async {
    final db = await getDatabase();
    final List<Map<String, dynamic>> maps = await db.query('medications');
    return List.generate(maps.length, (i) {
      return MedConstructer(
        name: maps[i]['name'],
        notes: maps[i]['notes'],
        dosage: maps[i]['dosage'],
        timesperday: maps[i]['timesperday'],
        reminderTime: DateTime.parse(maps[i]['reminderTime']),
        id: maps[i]['id'],
      );
    });
  }

  static Future<void> deleteMedication(int id) async {
    final db = await getDatabase();
    await db.delete(
      'medications',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<void> insertMedicalRecord(Map<String, dynamic> record) async {
    final db = await getDatabase();
    await db.insert(
      'medical_records',
      record,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<Map<String, dynamic>>> getMedicalRecords() async {
    final db = await getDatabase();
    return await db.query('medical_records');
  }

  static Future<void> deleteMedicalRecord(int id) async {
    final db = await getDatabase();
    await db.delete(
      'medical_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
