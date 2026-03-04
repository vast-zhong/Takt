import 'dart:async';
import 'package:flutter/services.dart';
import 'audio_service.dart';

class MetronomeEngine {
  Timer? _timer;
  final AudioService _audioService;
  
  MetronomeEngine(this._audioService);

  void start(int bpm, Function(int) onBeat) {
    stop();
    
    // 计算间隔 (毫秒)
    // 60,000 ms / BPM = ms per beat
    int intervalMs = (60000 / bpm).round();
    int beatCount = 0;

    _timer = Timer.periodic(Duration(milliseconds: intervalMs), (timer) {
      beatCount++;
      
      // 播放声音
      _audioService.playTick('tick'); 
      
      // 触感反馈
      HapticFeedback.lightImpact();

      // 回调更新UI
      onBeat(beatCount);
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  bool get isRunning => _timer != null && _timer!.isActive;
}
