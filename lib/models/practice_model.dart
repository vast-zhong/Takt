class PracticeRecord {
  final int? id;              // 数据库ID
  final DateTime date;        // 练习日期
  final int durationSeconds;  // 练习时长(秒)
  final int chordCount;       // 练习和弦数量
  final double avgBpm;        // 平均BPM
  final List<String> practicedChords; // 练习的和弦列表

  PracticeRecord({
    this.id,
    required this.date,
    required this.durationSeconds,
    required this.chordCount,
    required this.avgBpm,
    required this.practicedChords,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'duration_seconds': durationSeconds,
      'chord_count': chordCount,
      'avg_bpm': avgBpm,
      'practiced_chords': practicedChords.join(','), // 简单存为逗号分隔字符串
    };
  }

  factory PracticeRecord.fromMap(Map<String, dynamic> map) {
    return PracticeRecord(
      id: map['id'],
      date: DateTime.parse(map['date']),
      durationSeconds: map['duration_seconds'],
      chordCount: map['chord_count'],
      avgBpm: map['avg_bpm'],
      practicedChords: (map['practiced_chords'] as String).split(','),
    );
  }
}
