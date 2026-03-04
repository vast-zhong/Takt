import 'dart:async';
import 'package:flutter/services.dart';
import 'audio_service.dart';

class MetronomeEngine {
  Timer? _timer;
  final AudioService _audioService;
  
  MetronomeEngine(this._audioService);

  void start(int bpm, int timeSignature, Function(int) onBeat) {
    stop();
    
    // Calculate interval (ms)
    // 60,000 ms / BPM = ms per beat
    int intervalMs = (60000 / bpm).round();
    int beatCount = 0;

    _timer = Timer.periodic(Duration(milliseconds: intervalMs), (timer) {
      beatCount++;
      
      // Determine if it's the first beat (strong beat)
      // beatCount starts at 1
      int beatInBar = ((beatCount - 1) % timeSignature) + 1;
      bool isStrong = beatInBar == 1;
      
      // Play sound with strong beat indication
      _audioService.playTick('tick', isStrong: isStrong); 
      
      // Haptic feedback (stronger for first beat)
      if (isStrong) {
        HapticFeedback.mediumImpact();
      } else {
        HapticFeedback.lightImpact();
      }

      // Callback to update UI
      onBeat(beatCount);
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  bool get isRunning => _timer != null && _timer!.isActive;
}
