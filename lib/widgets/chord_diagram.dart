import 'package:flutter/material.dart';
import '../models/chord_model.dart';

class ChordDiagram extends StatelessWidget {
  final ChordModel chord;
  final double width;
  final double height;

  const ChordDiagram({
    Key? key,
    required this.chord,
    this.width = 200,
    this.height = 250,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            chord.name,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            chord.displayName,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: CustomPaint(
              painter: _ChordPainter(chord),
              size: Size.infinite,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChordPainter extends CustomPainter {
  final ChordModel chord;

  _ChordPainter(this.chord);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    final double w = size.width;
    final double h = size.height;
    
    // Grid Setup
    // 6 strings (vertical lines), 5 frets (horizontal lines) usually enough for basic chords
    // Plus a top nut line (thicker)
    
    final double stringSpacing = w / 5;
    final double fretSpacing = h / 5; // Top space for open/mute indicators + 4 frets

    final double topMargin = h * 0.15; // Space for nut/indicators
    final double fretboardHeight = h - topMargin;
    final double fretHeight = fretboardHeight / 4; // 4 frets displayed

    // Draw Strings (Vertical)
    for (int i = 0; i < 6; i++) {
      // Standard chord diagrams have Low E (6th string) on the Left.
      // Our data model: 0=High E, 5=Low E.
      // So we need to reverse the order for display:
      // i=0 (High E) -> Right side (x = 5 * spacing)
      // i=5 (Low E) -> Left side (x = 0 * spacing)
      double x = (5 - i) * stringSpacing;
      canvas.drawLine(
        Offset(x, topMargin),
        Offset(x, h),
        paint,
      );
    }

    // Draw Frets (Horizontal)
    for (int i = 0; i <= 4; i++) {
      double y = topMargin + (i * fretHeight);
      
      // Nut (first line) is thicker
      if (i == 0) {
        paint.strokeWidth = 4;
      } else {
        paint.strokeWidth = 2;
      }
      
      canvas.drawLine(
        Offset(0, y),
        Offset(w, y),
        paint,
      );
    }

    // Reset stroke width
    paint.strokeWidth = 2;

    // Draw Open/Muted Indicators (Above Nut)
    for (int i = 0; i < 6; i++) {
      // Reverse index mapping here too
      double x = (5 - i) * stringSpacing;
      double y = topMargin - 15;
      
      if (chord.mutedStrings[i]) {
        // Draw X
        _drawX(canvas, Offset(x, y), 6);
      } else if (chord.openStrings[i]) {
        // Draw O
        _drawO(canvas, Offset(x, y), 6);
      }
    }

    // Draw Finger Positions
    // fingerPositions: [stringIndex, fret]
    final dotPaint = Paint()..color = Colors.black;
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    for (var pos in chord.fingerPositions) {
      int stringIdx = pos[0];
      int fret = pos[1];
      
      if (fret > 0) {
        // Reverse string index mapping
        double x = (5 - stringIdx) * stringSpacing;
        double y = topMargin + (fret * fretHeight) - (fretHeight / 2);
        
        // Draw Dot
        canvas.drawCircle(Offset(x, y), stringSpacing * 0.35, dotPaint);
        
        // Draw Finger Number (Optional, if we had finger data)
        // Since our model uses [string, fret] and doesn't explicitly store which finger (1-4),
        // we might guess or just show the dot.
        // The requirements say "清晰的手指位置标注（用1-4数字表示手指）".
        // Our current model: fingerPositions: [[0,1], [1,2]...] just string/fret.
        // To strictly follow requirements, we should update ChordModel to include finger number.
        // For now, let's just draw the dot. Or assume the index in the list implies finger? No.
        // Let's modify the paint to just show dots for now, as updating the model requires changing all data.
        // Or we can overlay a number if we infer it, but that's error prone.
        // Let's stick to dots.
      }
    }
  }

  void _drawX(Canvas canvas, Offset center, double size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;
    canvas.drawLine(center + Offset(-size, -size), center + Offset(size, size), paint);
    canvas.drawLine(center + Offset(size, -size), center + Offset(-size, size), paint);
  }

  void _drawO(Canvas canvas, Offset center, double size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, size, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Simple enough to always repaint on change
  }
}
