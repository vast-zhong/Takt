## 1. 架构设计

```mermaid
graph TD
    A[Flutter App] --> B[Provider State Management]
    A --> C[Shared Preferences]
    A --> D[Audio Service]
    
    subgraph "Flutter UI Layer"
        B
    end
    
    subgraph "Data Persistence Layer"
        C
    end
    
    subgraph "Audio Processing Layer"
        D
    end
```

## 2. 技术描述

- **前端框架**: Flutter 3.0+
- **状态管理**: Provider 模式
- **数据存储**: shared_preferences + sqflite
- **音频处理**: audioplayers 插件
- **初始化工具**: flutter create

## 3. 目录结构

```
lib/
├── main.dart                 # 应用入口
├── models/
│   ├── chord_model.dart     # 和弦数据模型
│   ├── metronome_model.dart # 节拍器配置模型
│   └── practice_model.dart  # 练习记录模型
├── providers/
│   ├── chord_provider.dart  # 和弦状态管理
│   ├── metronome_provider.dart # 节拍器状态管理
│   └── practice_provider.dart  # 练习记录管理
├── services/
│   ├── metronome_service.dart  # 节拍器引擎
│   ├── chord_service.dart      # 和弦数据服务
│   ├── storage_service.dart    # 数据存储服务
│   └── audio_service.dart      # 音频播放服务
├── widgets/
│   ├── chord_diagram.dart      # 和弦图组件
│   ├── metronome_control.dart  # 节拍器控制组件
│   ├── training_modes.dart     # 训练模式选择组件
│   └── statistics_card.dart   # 统计卡片组件
├── screens/
│   ├── home_screen.dart       # 训练主页面
│   ├── settings_screen.dart   # 设置页面
│   └── statistics_screen.dart # 统计页面
└── utils/
    ├── constants.dart         # 常量定义
    └── chord_database.dart    # 和弦数据库
```

## 4. 核心类设计

### 4.1 数据模型类

**ChordModel** - 和弦数据模型
```dart
class ChordModel {
  final String name;          // 和弦名称 (如: C, Am, G7)
  final String displayName;   // 显示名称 (如: C大调, A小调)
  final List<List<int>> fingerPositions; // 手指位置 [弦][品]
  final List<bool> openStrings;        // 开放弦标识
  final List<bool> mutedStrings;       // 封闭弦标识
  final String chordType;     // 和弦类型 (major, minor, seventh, sus)
}
```

**MetronomeConfig** - 节拍器配置模型
```dart
class MetronomeConfig {
  final int bpm;              // 节拍速度 (40-200)
  final int timeSignature;    // 拍号 (4/4, 3/4, 6/8)
  final String soundType;     // 音色类型
  final bool isPlaying;       // 播放状态
  final int currentBeat;      // 当前拍数
}
```

**PracticeRecord** - 练习记录模型
```dart
class PracticeRecord {
  final DateTime date;        // 练习日期
  final Duration duration;      // 练习时长
  final int chordCount;       // 练习和弦数量
  final double avgBpm;        // 平均BPM
  final List<String> practicedChords; // 练习的和弦列表
}
```

### 4.2 服务类

**MetronomeEngine** - 节拍器引擎
```dart
class MetronomeEngine {
  // 使用Timer实现精确节拍
  Timer? _timer;
  int _currentBeat = 0;
  
  void start(int bpm, Function(int) onBeat) {
    // 计算间隔时间 (60000ms / BPM)
    // 启动定时器，每拍触发回调
  }
  
  void stop() {
    // 停止节拍器
  }
  
  void reset() {
    // 重置节拍计数
  }
}
```

**ChordDatabase** - 和弦数据库服务
```dart
class ChordDatabase {
  static final List<ChordModel> chords = [
    // 50+ 常用和弦数据
    ChordModel(
      name: 'C',
      displayName: 'C大调',
      fingerPositions: [[0,1], [1,2], [0,3], [2,4], [3,5], [0,6]],
      openStrings: [true, false, true, false, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major'
    ),
    // 更多和弦数据...
  ];
  
  static List<ChordModel> getRandomChords(int count) {
    // 随机获取指定数量的和弦
  }
}
```

## 5. 数据存储设计

### 5.1 存储结构

使用 **shared_preferences** 存储用户设置：
- 当前BPM设置
- 选择的拍号
- 音色偏好
- 训练模式配置

使用 **sqflite** 存储练习记录：
- 每日练习时长
- 练习的和弦记录
- 训练进度数据

### 5.2 数据访问接口

```dart
class StorageService {
  // 保存用户设置
  Future<void> saveSettings(MetronomeConfig config);
  
  // 读取用户设置
  Future<MetronomeConfig> loadSettings();
  
  // 保存练习记录
  Future<void> savePracticeRecord(PracticeRecord record);
  
  // 获取练习统计
  Future<PracticeStatistics> getPracticeStatistics();
}
```

## 6. 关键组件设计

### 6.1 ChordDiagram 组件
```dart
class ChordDiagram extends StatelessWidget {
  final ChordModel chord;
  final double size;
  
  @override
  Widget build(BuildContext context) {
    // 绘制和弦图
    // 显示手指位置、开放弦、封闭弦
    // 支持不同尺寸适配
  }
}
```

### 6.2 MetronomeControl 组件
```dart
class MetronomeControl extends StatefulWidget {
  final int bpm;
  final bool isPlaying;
  final Function() onPlayPause;
  final Function() onReset;
  
  @override
  _MetronomeControlState createState() => _MetronomeControlState();
}
```

### 6.3 TrainingModeSelector 组件
```dart
class TrainingModeSelector extends StatelessWidget {
  final TrainingMode currentMode;
  final Function(TrainingMode) onModeChanged;
  
  // 单拍切换、小节切换、自定义切换、随机模式
}
```

## 7. 状态管理架构

使用 **Provider** 模式管理应用状态：

```dart
// 主要Provider类
class ChordProvider extends ChangeNotifier {
  List<ChordModel> _currentChords = [];
  int _currentChordIndex = 0;
  
  void nextChord() {
    // 切换到下一个和弦
    notifyListeners();
  }
}

class MetronomeProvider extends ChangeNotifier {
  MetronomeConfig _config;
  MetronomeEngine _engine;
  
  void start() {
    // 启动节拍器
    notifyListeners();
  }
}

class PracticeProvider extends ChangeNotifier {
  PracticeStatistics _statistics;
  
  void updatePracticeTime(Duration time) {
    // 更新练习时间
    notifyListeners();
  }
}
```

## 8. 性能优化策略

### 8.1 节拍器精度优化
- 使用高精度的Timer实现
- 避免UI线程阻塞
- 预加载音频资源

### 8.2 内存管理
- 及时释放不再使用的资源
- 使用const构造函数优化Widget重建
- 图片资源懒加载

### 8.3 响应速度优化
- 异步处理数据存储
- 使用Isolate处理复杂计算
- 缓存常用数据