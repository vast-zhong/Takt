import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/metronome_model.dart';
import '../services/metronome_service.dart';
import '../services/storage_service.dart';

class MetronomeProvider extends ChangeNotifier {
  final MetronomeEngine _engine;
  final StorageService _storage;
  
  MetronomeConfig _config = const MetronomeConfig();
  MetronomeConfig get config => _config;

  // Stream controller to broadcast beats to other providers/UI without full rebuilds if needed
  final _beatController = StreamController<int>.broadcast();
  Stream<int> get beatStream => _beatController.stream;

  MetronomeProvider(this._engine, this._storage) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _config = await _storage.loadSettings();
    notifyListeners();
  }

  void updateBpm(int bpm) {
    if (bpm < 40) bpm = 40;
    if (bpm > 200) bpm = 200;
    _config = _config.copyWith(bpm: bpm);
    _saveSettings();
    _restartIfPlaying();
    notifyListeners();
  }

  void updateTimeSignature(int signature) {
    _config = _config.copyWith(timeSignature: signature);
    _saveSettings();
    _restartIfPlaying();
    notifyListeners();
  }

  void updateSoundType(String type) {
    _config = _config.copyWith(soundType: type);
    _saveSettings();
    _restartIfPlaying();
    notifyListeners();
  }

  void updateStrongBeatSoundType(String type) {
    _config = _config.copyWith(strongBeatSoundType: type);
    _saveSettings();
    _restartIfPlaying();
    notifyListeners();
  }

  void updateVibrationEnabled(bool enabled) {
    _config = _config.copyWith(vibrationEnabled: enabled);
    _saveSettings();
    _restartIfPlaying();
    notifyListeners();
  }

  void togglePlay() {
    bool isPlaying = !_config.isPlaying;
    _config = _config.copyWith(isPlaying: isPlaying, currentBeat: 1);
    
    if (isPlaying) {
      _engine.start(
        _config.bpm,
        _config.timeSignature,
        _config.soundType,
        _config.strongBeatSoundType,
        _config.vibrationEnabled,
        _onBeat,
      );
    } else {
      _engine.stop();
    }
    notifyListeners();
  }

  void stop() {
    if (_config.isPlaying) {
      togglePlay();
    }
  }

  void _onBeat(int totalBeats) {
    // Calculate current beat in bar (1, 2, 3, 4...)
    int beatInBar = ((totalBeats - 1) % _config.timeSignature) + 1;
    
    // Update state (careful with notifyListeners frequency)
    _config = _config.copyWith(currentBeat: beatInBar);
    notifyListeners();
    
    // Broadcast total beats for other listeners (e.g. ChordProvider)
    _beatController.add(totalBeats);
  }

  void _restartIfPlaying() {
    if (_config.isPlaying) {
      _engine.start(
        _config.bpm,
        _config.timeSignature,
        _config.soundType,
        _config.strongBeatSoundType,
        _config.vibrationEnabled,
        _onBeat,
      );
    }
  }

  Future<void> _saveSettings() async {
    await _storage.saveSettings(_config);
  }

  @override
  void dispose() {
    _engine.stop();
    _beatController.close();
    super.dispose();
  }
}
