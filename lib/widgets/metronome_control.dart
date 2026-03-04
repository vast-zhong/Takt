import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/metronome_model.dart';
import '../providers/metronome_provider.dart';
import '../providers/practice_provider.dart';

class MetronomeControl extends StatelessWidget {
  const MetronomeControl({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MetronomeProvider>(context);
    final practiceProvider = Provider.of<PracticeProvider>(
      context,
      listen: false,
    );
    final config = provider.config;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900], // Dark background
        borderRadius: BorderRadius.circular(16),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'BPM',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    Text(
                      '${config.bpm}',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: config.bpm.toDouble(),
                  min: 40,
                  max: 200,
                  activeColor: Colors.orange,
                  inactiveColor: Colors.grey[700],
                  onChanged: (value) {
                    provider.updateBpm(value.round());
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildTimeSignatureSelector(context, provider),
                    GestureDetector(
                      onTap: () {
                        if (!config.isPlaying) {
                          practiceProvider.startSession();
                        } else {
                          practiceProvider.stopSession(config.bpm.toDouble());
                        }
                        provider.togglePlay();
                      },
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.4),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          config.isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    _buildBeatIndicator(config),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeSignatureSelector(
    BuildContext context,
    MetronomeProvider provider,
  ) {
    return DropdownButton<int>(
      value: provider.config.timeSignature,
      dropdownColor: Colors.grey[850],
      underline: Container(),
      icon: const Icon(Icons.arrow_drop_down, color: Colors.orange),
      style: const TextStyle(color: Colors.white, fontSize: 18),
      items: const [
        DropdownMenuItem(value: 4, child: Text('4/4')),
        DropdownMenuItem(value: 3, child: Text('3/4')),
        DropdownMenuItem(value: 6, child: Text('6/8')),
      ],
      onChanged: (val) {
        if (val != null) {
          provider.updateTimeSignature(val);
        }
      },
    );
  }

  Widget _buildBeatIndicator(MetronomeConfig config) {
    // Determine color based on beat
    // Beat 1: Red (Strong), Others: Yellow/Green (Weak)
    Color color = Colors.grey[800]!;
    if (config.isPlaying) {
      if (config.currentBeat == 1) {
        color = Colors.redAccent;
      } else {
        color = Colors.orangeAccent.withOpacity(0.5);
      }
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24, width: 2),
      ),
      child: Center(
        child: Text(
          config.isPlaying ? '${config.currentBeat}' : '-',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
