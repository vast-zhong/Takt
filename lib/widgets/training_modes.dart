import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chord_provider.dart';
import '../utils/constants.dart';

class TrainingModeSelector extends StatelessWidget {
  const TrainingModeSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ChordProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildModeButton(
                context,
                label: '每拍切换',
                mode: AppTrainingMode.oneBeat,
                currentMode: provider.trainingConfig.mode,
                onTap: () => provider.updateTrainingMode(AppTrainingMode.oneBeat),
              ),
              const SizedBox(width: 8),
              _buildModeButton(
                context,
                label: '小节切换',
                mode: AppTrainingMode.oneBar,
                currentMode: provider.trainingConfig.mode,
                onTap: () => provider.updateTrainingMode(AppTrainingMode.oneBar),
              ),
              const SizedBox(width: 8),
              _buildModeButton(
                context,
                label: '自定义',
                mode: AppTrainingMode.custom,
                currentMode: provider.trainingConfig.mode,
                onTap: () => provider.updateTrainingMode(AppTrainingMode.custom),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildModeButton(
    BuildContext context, {
    required String label,
    required AppTrainingMode mode,
    required AppTrainingMode currentMode,
    required VoidCallback onTap,
  }) {
    final isSelected = mode == currentMode;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.grey[800],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
