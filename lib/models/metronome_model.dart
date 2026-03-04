class MetronomeConfig {
  final int bpm;              // 节拍速度 (40-200)
  final int timeSignature;    // 拍号 (4代表4/4拍, 3代表3/4拍, 6代表6/8拍)
  final String soundType;     // 音色类型 ('tick', 'woodblock', 'beep')
  final bool isPlaying;       // 播放状态
  final int currentBeat;      // 当前拍数 (1-based)

  const MetronomeConfig({
    this.bpm = 60,
    this.timeSignature = 4,
    this.soundType = 'tick',
    this.isPlaying = false,
    this.currentBeat = 1,
  });

  MetronomeConfig copyWith({
    int? bpm,
    int? timeSignature,
    String? soundType,
    bool? isPlaying,
    int? currentBeat,
  }) {
    return MetronomeConfig(
      bpm: bpm ?? this.bpm,
      timeSignature: timeSignature ?? this.timeSignature,
      soundType: soundType ?? this.soundType,
      isPlaying: isPlaying ?? this.isPlaying,
      currentBeat: currentBeat ?? this.currentBeat,
    );
  }
}
