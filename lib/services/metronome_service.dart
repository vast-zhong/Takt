import 'dart:async';
import 'package:flutter/services.dart';
import 'audio_service.dart';

class MetronomeEngine {
  Timer? _timer;
  final AudioService _audioService;
  
  MetronomeEngine(this._audioService);

  void start(
    int bpm,
    int timeSignature,
    String weakBeatSoundType,
    String strongBeatSoundType,
    bool vibrationEnabled,
    Function(int) onBeat,
  ) {
    stop();

    final int intervalMs = (60000 / bpm).round();
    int beatCount = 0;
    void emitBeat() {
      beatCount++;
      final int beatInBar = ((beatCount - 1) % timeSignature) + 1;
      final bool isStrong = beatInBar == 1;
      _audioService.playTick(
        weakBeatSoundType: weakBeatSoundType,
        strongBeatSoundType: strongBeatSoundType,
        isStrong: isStrong,
      );
      if (vibrationEnabled) {
        if (isStrong) {
          HapticFeedback.mediumImpact();
        } else {
          HapticFeedback.lightImpact();
        }
      }
      onBeat(beatCount);
    }

    emitBeat();
    _timer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      emitBeat();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  bool get isRunning => _timer != null && _timer!.isActive;
}
