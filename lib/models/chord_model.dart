class ChordModel {
  final String name;          // 和弦名称 (如: C, Am, G7)
  final String displayName;   // 显示名称 (如: C大调, A小调)
  final List<List<int>> fingerPositions; // 手指位置 [弦(0-5)][品(1-N)]
  final List<bool> openStrings;        // 开放弦标识 (true为开放弦, false为需要按或静音)
  final List<bool> mutedStrings;       // 封闭弦标识 (true为静音, false为发声)
  final String chordType;     // 和弦类型 (major, minor, seventh, sus)

  const ChordModel({
    required this.name,
    required this.displayName,
    required this.fingerPositions,
    required this.openStrings,
    required this.mutedStrings,
    required this.chordType,
  });

  // 用于JSON序列化/反序列化（如果有需要）
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'displayName': displayName,
      'fingerPositions': fingerPositions,
      'openStrings': openStrings,
      'mutedStrings': mutedStrings,
      'chordType': chordType,
    };
  }

  factory ChordModel.fromJson(Map<String, dynamic> json) {
    return ChordModel(
      name: json['name'],
      displayName: json['displayName'],
      fingerPositions: List<List<int>>.from(json['fingerPositions'].map((x) => List<int>.from(x))),
      openStrings: List<bool>.from(json['openStrings']),
      mutedStrings: List<bool>.from(json['mutedStrings']),
      chordType: json['chordType'],
    );
  }
}
