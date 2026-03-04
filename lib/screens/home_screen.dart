import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chord_provider.dart';
import '../widgets/chord_diagram.dart';
import '../widgets/metronome_control.dart';
import '../widgets/training_modes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final totalHeight = constraints.maxHeight;
              final titleHeight = totalHeight * 0.1;
              final chordHeight = totalHeight * 0.5;
              final controlHeight = totalHeight * 0.4;

              return Column(
                children: [
                  SizedBox(
                    height: titleHeight,
                    child: const Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '和弦训练',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: chordHeight,
                    child: Center(
                      child: Consumer<ChordProvider>(
                        builder: (context, chordProvider, child) {
                          final chord = chordProvider.currentChord;
                          if (chord == null) {
                            return const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Ready?',
                                style: TextStyle(fontSize: 48, color: Colors.white54),
                              ),
                            );
                          }
                          return FittedBox(
                            fit: BoxFit.contain,
                            child: ChordDiagram(
                              chord: chord,
                              width: 300,
                              height: 380,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: controlHeight,
                    child: Column(
                      children: [
                        const SizedBox(height: 4),
                        const TrainingModeSelector(),
                        const SizedBox(height: 8),
                        const Expanded(
                          child: MetronomeControl(),
                        ),
                        const SizedBox(height: 6),
                        Consumer<ChordProvider>(
                          builder: (context, provider, child) {
                            return Text(
                              provider.nextChord != null ? 'Next: ${provider.nextChord?.name}' : '',
                              style: const TextStyle(color: Colors.white54, fontSize: 13),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
