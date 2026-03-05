import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/metronome_model.dart';
import '../models/practice_model.dart';

class StorageService {
  static const String _dbName = 'practice_records.db';
  static const String _tableName = 'records';
  
  Database? _db;

  // 初始化数据库
  Future<void> init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            duration_seconds INTEGER NOT NULL,
            chord_count INTEGER NOT NULL,
            avg_bpm REAL NOT NULL,
            practiced_chords TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // Shared Preferences: Save Settings
  Future<void> saveSettings(MetronomeConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('bpm', config.bpm);
    await prefs.setInt('timeSignature', config.timeSignature);
    await prefs.setString('soundType', config.soundType);
    await prefs.setString('strongBeatSoundType', config.strongBeatSoundType);
    await prefs.setBool('vibrationEnabled', config.vibrationEnabled);
  }

  // Shared Preferences: Load Settings
  Future<MetronomeConfig> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return MetronomeConfig(
      bpm: prefs.getInt('bpm') ?? 60,
      timeSignature: prefs.getInt('timeSignature') ?? 4,
      soundType: prefs.getString('soundType') ?? 'tick',
      strongBeatSoundType: prefs.getString('strongBeatSoundType') ?? 'woodblock',
      vibrationEnabled: prefs.getBool('vibrationEnabled') ?? true,
    );
  }

  // SQLite: Save Practice Record
  Future<void> savePracticeRecord(PracticeRecord record) async {
    if (_db == null) await init();
    await _db!.insert(_tableName, record.toMap());
  }

  // SQLite: Get All Records
  Future<List<PracticeRecord>> getPracticeRecords() async {
    if (_db == null) await init();
    final List<Map<String, dynamic>> maps = await _db!.query(_tableName, orderBy: "date DESC");
    return List.generate(maps.length, (i) {
      return PracticeRecord.fromMap(maps[i]);
    });
  }
}
