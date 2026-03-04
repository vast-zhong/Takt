import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/chord_model.dart';
import '../utils/chord_database.dart';
import '../utils/constants.dart';
import 'metronome_provider.dart';
import 'practice_provider.dart';

class ChordProvider extends ChangeNotifier {
  List<ChordModel> _allChords = [];
  List<ChordModel> _activeChords = []; // Pool of chords to practice
  ChordModel? _currentChord;
  ChordModel? _nextChord;
  
  TrainingConfig _trainingConfig = TrainingConfig();
  TrainingConfig get trainingConfig => _trainingConfig;

  ChordModel? get currentChord => _currentChord;
  ChordModel? get nextChord => _nextChord;
  
  // Subscription to metronome beats
  StreamSubscription<int>? _beatSubscription;
  int _lastBeatTotal = 0;
  
  PracticeProvider? _practiceProvider;

  ChordProvider() {
    _allChords = ChordDatabase.chords;
    _activeChords = List.from(_allChords); // Default to all
    _pickNextChord();
    _currentChord = _nextChord; // Initialize
    _pickNextChord();
  }

  void setMetronomeProvider(MetronomeProvider metronomeProvider) {
    _beatSubscription?.cancel();
    _beatSubscription = metronomeProvider.beatStream.listen((totalBeats) {
      _handleBeat(totalBeats, metronomeProvider.config.timeSignature);
    });
  }
  
  void setPracticeProvider(PracticeProvider practiceProvider) {
    _practiceProvider = practiceProvider;
  }

  void updateTrainingMode(AppTrainingMode mode) {
    _trainingConfig.mode = mode;
    notifyListeners();
  }

  void updateCustomInterval(int interval) {
    _trainingConfig.customIntervalBeats = interval;
    notifyListeners();
  }

  void updateKey(String key) {
    if (_trainingConfig.selectedKey == key) return;
    
    _trainingConfig.selectedKey = key;
    
    // Refresh active chords based on new key
    if (key == 'All') {
      _activeChords = List.from(_allChords);
    } else {
      _activeChords = ChordDatabase.getChordsByKey(key);
    }
    
    // Pick a new chord from the new pool
    _pickNextChord();
    
    // If currently displayed chord is not in the new key, maybe switch immediately?
    // Let's just update next chord. Current chord remains until switch.
    // Or better: force a switch if the user explicitly changed settings.
    _switchToNext(); // This will make the change feel responsive.
    
    notifyListeners();
  }

  void _handleBeat(int totalBeats, int timeSignature) {
    bool shouldSwitch = false;
    
    // Calculate beats elapsed since start or last switch?
    // Let's rely on the interval logic.
    // If we just started, totalBeats starts at 1.
    
    switch (_trainingConfig.mode) {
      case AppTrainingMode.oneBeat:
        shouldSwitch = true; // Every beat
        break;
      case AppTrainingMode.oneBar:
        // Switch when a bar completes, i.e., current beat is 1?
        // Or rather, when we just finished the last beat of the previous bar.
        // If beatInBar == 1, it means we just started a new bar.
        // Let's assume the metronome sends the beat number of the beat that just started.
        // So if beatInBar is 1, we switch.
        int beatInBar = ((totalBeats - 1) % timeSignature) + 1;
        if (beatInBar == 1 && totalBeats > 1) { 
           // totalBeats > 1 to avoid switching immediately on start if we consider start as a switch
           shouldSwitch = true;
        } else if (totalBeats == 1) {
           // On the very first beat, we usually just show the initial chord, no switch needed if we already set it.
           // But if we want to "start" the progression, maybe?
           // Let's stick to switching *after* a bar.
           shouldSwitch = false;
        }
        break;
      case AppTrainingMode.custom:
        if ((totalBeats - 1) % _trainingConfig.customIntervalBeats == 0 && totalBeats > 1) {
          shouldSwitch = true;
        }
        break;
    }

    if (shouldSwitch) {
      _switchToNext();
    }
  }

  void _switchToNext() {
    _currentChord = _nextChord;
    if (_currentChord != null) {
      _practiceProvider?.incrementChordCount(_currentChord!.name);
    }
    _pickNextChord();
    notifyListeners();
  }

  void _pickNextChord() {
    if (_activeChords.isEmpty) return;
    
    if (_trainingConfig.isRandomOrder) {
      final random = Random();
      _nextChord = _activeChords[random.nextInt(_activeChords.length)];
      // Prevent same chord twice? Optional.
      if (_activeChords.length > 1 && _nextChord == _currentChord) {
        _pickNextChord(); // Retry
      }
    } else {
      // Sequential logic (omitted for now as requirements emphasize random/switching)
      // Just random for now.
       final random = Random();
      _nextChord = _activeChords[random.nextInt(_activeChords.length)];
    }
  }

  @override
  void dispose() {
    _beatSubscription?.cancel();
    super.dispose();
  }
}
