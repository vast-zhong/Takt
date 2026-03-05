import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/metronome_model.dart';

void main() {
  test('MetronomeConfig copyWith 保留并更新字段', () {
    const config = MetronomeConfig(
      bpm: 120,
      timeSignature: 4,
      soundType: 'tick',
      vibrationEnabled: true,
      isPlaying: false,
      currentBeat: 1,
    );

    final updated = config.copyWith(
      bpm: 90,
      soundType: 'woodblock',
      vibrationEnabled: false,
      currentBeat: 3,
    );

    expect(updated.bpm, 90);
    expect(updated.timeSignature, 4);
    expect(updated.soundType, 'woodblock');
    expect(updated.vibrationEnabled, false);
    expect(updated.isPlaying, false);
    expect(updated.currentBeat, 3);
  });
}
