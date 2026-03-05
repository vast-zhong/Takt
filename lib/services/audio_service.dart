import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  final AudioPlayer _weakPlayer = AudioPlayer(playerId: 'weak_beat');
  final AudioPlayer _strongPlayer = AudioPlayer(playerId: 'strong_beat');
  
  Future<void> init() async {
    await _weakPlayer.setReleaseMode(ReleaseMode.stop);
    await _strongPlayer.setReleaseMode(ReleaseMode.stop);
    await _weakPlayer.setVolume(0.75);
    await _strongPlayer.setVolume(1.0);
  }

  Future<void> playTick({
    required String weakBeatSoundType,
    required String strongBeatSoundType,
    required bool isStrong,
  }) async {
    final String source = isStrong
        ? _resolveSource(strongBeatSoundType)
        : _resolveSource(weakBeatSoundType);
    final AudioPlayer player = isStrong ? _strongPlayer : _weakPlayer;

    try {
      await player.stop();
      await player.play(AssetSource(source));
    } catch (e) {
      debugPrint('Error playing sound ($source): $e');
    }
  }

  String _resolveSource(String soundType) {
    switch (soundType) {
      case 'woodblock':
        return 'sounds/woodblock.wav';
      case 'beep':
        return 'sounds/beep.wav';
      case 'tick':
      default:
        return 'sounds/tick.wav';
    }
  }

  void dispose() {
    _weakPlayer.dispose();
    _strongPlayer.dispose();
  }
}
