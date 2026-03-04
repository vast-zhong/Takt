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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      // Removing decoration to let HomeScreen handle the container style
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Use a column that can scroll if absolutely necessary, but prioritize fitting
          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Main Controls Row: Play Button, Slider, BPM
                Row(
                  children: [
                    // Play/Pause Button
                    GestureDetector(
                      onTap: () {
                        if (!config.isPlaying) {
                          practiceProvider.startSession();
                        } else {
                          practiceProvider.stopSession(config.bpm.toDouble());
                        }
                        provider.togglePlay();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE67E22),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFE67E22).withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          config.isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Slider and BPM Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                'BPM',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.5),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              Text(
                                '${config.bpm}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 24,
                            child: SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: const Color(0xFFE67E22),
                                inactiveTrackColor: Colors.white.withOpacity(
                                  0.1,
                                ),
                                thumbColor: const Color(0xFFE67E22),
                                overlayColor: const Color(
                                  0xFFE67E22,
                                ).withOpacity(0.2),
                                trackHeight: 3.0,
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 6.0,
                                ),
                                overlayShape: const RoundSliderOverlayShape(
                                  overlayRadius: 14.0,
                                ),
                              ),
                              child: Slider(
                                value: config.bpm.toDouble(),
                                min: 40,
                                max: 200,
                                onChanged: (value) {
                                  provider.updateBpm(value.round());
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Secondary Controls: Time Signature & Beat Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Time Signature
                    Container(
                      height: 32,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: _buildTimeSignatureSelector(context, provider),
                    ),

                    // Beat Indicator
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
    return DropdownButtonHideUnderline(
      child: DropdownButton<int>(
        value: provider.config.timeSignature,
        dropdownColor: const Color(0xFF2C3E50),
        icon: const Icon(
          Icons.arrow_drop_down_rounded,
          color: Colors.white70,
          size: 22,
        ),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        items: const [
          DropdownMenuItem(value: 4, child: Text('4/4  ')),
          DropdownMenuItem(value: 3, child: Text('3/4  ')),
          DropdownMenuItem(value: 6, child: Text('6/8  ')),
        ],
        onChanged: (val) {
          if (val != null) {
            provider.updateTimeSignature(val);
          }
        },
      ),
    );
  }

  Widget _buildBeatIndicator(MetronomeConfig config) {
    // Determine color based on beat
    Color color = Colors.white.withOpacity(0.1);
    if (config.isPlaying) {
      if (config.currentBeat == 1) {
        color = const Color(0xFFE74C3C); // Red for strong beat
      } else {
        color = const Color(
          0xFFF1C40F,
        ).withOpacity(0.6); // Yellow for weak beat
      }
    }

    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.5),
      ),
      child: Center(
        child: Text(
          config.isPlaying ? '${config.currentBeat}' : '-',
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
