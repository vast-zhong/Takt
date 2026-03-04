import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();
  
  // 预加载音频资源
  Future<void> init() async {
    // 设置音频上下文等（如果需要）
    await _player.setReleaseMode(ReleaseMode.stop);
  }

  Future<void> playTick(String soundType) async {
    String source;
    switch (soundType) {
      case 'woodblock':
        source = 'sounds/woodblock.wav';
        break;
      case 'beep':
        source = 'sounds/beep.wav';
        break;
      case 'tick':
      default:
        source = 'sounds/tick.wav';
        break;
    }
    
    try {
      if (_player.state == PlayerState.playing) {
        await _player.stop();
      }
      await _player.play(AssetSource(source));
    } catch (e) {
      debugPrint('Error playing sound ($source): $e');
    }
  }

  void dispose() {
    _player.dispose();
  }
}
