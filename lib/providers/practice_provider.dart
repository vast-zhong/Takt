import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/practice_model.dart';
import '../services/storage_service.dart';

class PracticeProvider extends ChangeNotifier {
  final StorageService _storage;
  
  List<PracticeRecord> _records = [];
  List<PracticeRecord> get records => _records;
  
  // Current Session Data
  DateTime? _sessionStartTime;
  int _sessionDurationSeconds = 0;
  int _sessionChordCount = 0;
  List<String> _sessionChords = [];
  Timer? _timer;
  bool _isPracticing = false;

  bool get isPracticing => _isPracticing;
  int get sessionDurationSeconds => _sessionDurationSeconds;
  int get sessionChordCount => _sessionChordCount;

  PracticeProvider(this._storage) {
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    _records = await _storage.getPracticeRecords();
    notifyListeners();
  }

  void startSession() {
    if (_isPracticing) return;
    
    _isPracticing = true;
    _sessionStartTime = DateTime.now();
    _sessionDurationSeconds = 0;
    _sessionChordCount = 0;
    _sessionChords = [];
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _sessionDurationSeconds++;
      notifyListeners();
    });
    
    notifyListeners();
  }

  void stopSession(double currentBpm) {
    if (!_isPracticing) return;
    
    _timer?.cancel();
    _timer = null;
    _isPracticing = false;
    
    if (_sessionDurationSeconds > 0) {
      _saveSession(currentBpm);
    }
    
    notifyListeners();
  }

  void incrementChordCount(String chordName) {
    if (_isPracticing) {
      _sessionChordCount++;
      if (!_sessionChords.contains(chordName)) {
        _sessionChords.add(chordName);
      }
      notifyListeners();
    }
  }

  Future<void> _saveSession(double avgBpm) async {
    final record = PracticeRecord(
      date: _sessionStartTime ?? DateTime.now(),
      durationSeconds: _sessionDurationSeconds,
      chordCount: _sessionChordCount,
      avgBpm: avgBpm,
      practicedChords: _sessionChords,
    );
    
    await _storage.savePracticeRecord(record);
    _records.insert(0, record); // Prepend to local list
    notifyListeners();
  }
  
  // Statistics Getters
  int get totalPracticeSeconds => _records.fold(0, (sum, item) => sum + item.durationSeconds);
  int get totalChordsPracticed => _records.fold(0, (sum, item) => sum + item.chordCount);
  
  // ... more stats logic
}
