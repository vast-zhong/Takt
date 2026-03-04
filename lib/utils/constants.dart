enum TrainingMode {
  singleBeat,      // 单拍切换 (每拍)
  barSwitch,       // 小节切换 (每小节)
  customSwitch,    // 自定义切换 (每N拍/小节)
  random,          // 随机模式 (配合上述切换时机，或者独立逻辑？通常随机是指顺序随机，切换时机由上述决定。这里似乎是指"模式"混合了时机和顺序)
}

// 让我们重新定义一下：
// 切换时机 (Timing): 每拍, 每小节, 自定义(每N拍)
// 切换顺序 (Order): 顺序, 随机
// 需求中：
// - 单拍切换：每拍自动切换 (时机=1拍, 顺序=?) -> 假设顺序或随机皆可，但通常练习是随机和弦
// - 小节切换：每完整一小节切换 (时机=TimeSignature拍)
// - 自定义切换：每N拍
// - 随机模式：从和弦库中随机选择 -> 这是指"内容"，不是"时机"。
// 但需求描述列在一起。
// 我们把 TrainingMode 定义为 "切换策略"。

enum SwitchTiming {
  everyBeat,
  everyBar,
  custom,
}

enum ChordOrder {
  sequential,
  random,
}

// 为了简化 UI 绑定，我们还是按照需求文档的分类来做枚举，但在逻辑中拆解
enum AppTrainingMode {
  oneBeat,      // 单拍切换 (Timing: 1 beat, Order: Random usually?)
  oneBar,       // 小节切换 (Timing: Bar, Order: Random)
  custom,       // 自定义 (Timing: Custom N beats, Order: Random)
  // 随机模式这个选项在需求里是和前三个并列的。
  // "随机模式：从和弦库中随机选择和弦进行练习" -> 这听起来像是一个"开关"或者"和弦源"的设置。
  // 如果"单拍切换"是顺序的，那"随机模式"就是随机的？
  // 通常这种App，核心就是练随机和弦。
  // 让我们假设所有模式默认都是"随机取和弦"，区别在于"切换时机"。
  // 除非用户选了特定的"和弦进行"(Progression)。
  // 简单起见：我们实现一个 TrainingConfig 类。
}

class TrainingConfig {
  AppTrainingMode mode;
  int customIntervalBeats; // for custom mode
  bool isRandomOrder;
  String selectedKey; // Selected Key (e.g. 'C', 'G', 'All')

  TrainingConfig({
    this.mode = AppTrainingMode.oneBar,
    this.customIntervalBeats = 4,
    this.isRandomOrder = true,
    this.selectedKey = 'All',
  });
}
