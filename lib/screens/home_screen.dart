import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chord_provider.dart';
import '../widgets/chord_diagram.dart';
import '../widgets/metronome_control.dart';
import '../widgets/training_modes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  Widget _buildKeySelector(BuildContext context) {
    return Consumer<ChordProvider>(
      builder: (context, provider, child) {
        final keys = ['All', 'C', 'D', 'E', 'F', 'G', 'A', 'B'];
        return Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: keys.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final keyName = keys[index];
              final isSelected = provider.trainingConfig.selectedKey == keyName;
              return GestureDetector(
                onTap: () => provider.updateKey(keyName),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFE67E22).withOpacity(0.2)
                        : Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFE67E22)
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    keyName == 'All' ? '全部' : '$keyName调',
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFFE67E22)
                          : Colors.white60,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2C3E50), Color(0xFF34495E)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 8.0, // Reduced vertical padding
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 60,
                  child: const Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '和弦训练',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 2),
                              blurRadius: 4.0,
                              color: Colors.black26,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Consumer<ChordProvider>(
                      builder: (context, chordProvider, child) {
                        final chord = chordProvider.currentChord;
                        if (chord == null) {
                          return const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Ready?',
                              style: TextStyle(
                                fontSize: 48,
                                color: Colors.white54,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          );
                        }
                        return Container(
                          constraints: const BoxConstraints(maxHeight: 400), // Limit max height
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(16), // Reduced padding
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: ChordDiagram(
                              chord: chord,
                              width: 300,
                              height: 380,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const TrainingModeSelector(),
                          const SizedBox(height: 8),
                          _buildKeySelector(context),
                          const SizedBox(height: 8),
                          const MetronomeControl(),
                          const SizedBox(height: 4),
                          Consumer<ChordProvider>(
                            builder: (context, provider, child) {
                              return Text(
                                provider.nextChord != null
                                    ? 'Next: ${provider.nextChord?.name}'
                                    : '',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(
                                    0.4,
                                  ),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.5,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
