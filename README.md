# Chord Trainer App (和弦练习助手)

一款专为吉他学习者设计的节拍器与和弦切换联动训练工具。

## 功能特性

- **节拍器**: 支持 40-200 BPM 调节，多种拍号 (4/4, 3/4, 6/8) 和音色选择。
- **和弦库**: 内置常用和弦指法图，支持大调、小调等。
- **训练模式**:
  - 单拍切换
  - 小节切换
  - 自定义切换 (每 N 拍)
  - 随机和弦练习
- **统计分析**: 记录每日练习时长、和弦掌握数量及趋势分析。

## 开发环境

- Flutter SDK: ^3.0.0
- Dart SDK: ^3.0.0

## 快速开始

1.  **安装依赖**:
    ```bash
    flutter pub get
    ```

2.  **添加音效文件**:
    本项目使用 `audioplayers` 播放节拍音效。请在 `assets/sounds/` 目录下添加以下文件（或修改代码使用其他文件名）：
    - `tick.mp3` (默认)
    - `woodblock.mp3`
    - `beep.mp3`

    *注意: 如果没有音效文件，节拍器将静音运行，并在控制台输出提示。*

3.  **运行应用**:
    ```bash
    flutter run
    ```

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
├── providers/                # 状态管理 (Provider)
├── services/                 # 核心服务 (Audio, Storage, Engine)
├── screens/                  # 页面 (Home, Settings, Stats)
├── widgets/                  # UI组件 (ChordDiagram, Controls)
└── utils/                    # 工具类与常量
```

## 技术栈

- **State Management**: Provider
- **Local Storage**: Shared Preferences (Settings), SQLite (Practice Records)
- **Audio**: audioplayers
- **Charts**: fl_chart
