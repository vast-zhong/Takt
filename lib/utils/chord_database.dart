import '../models/chord_model.dart';

class ChordDatabase {
  static const List<String> keys = ['All', 'C', 'D', 'E', 'F', 'G', 'A', 'B'];

  // Mapping of Key -> List of Chord Names (Diatonic Chords: I, ii, iii, IV, V, vi, vii°)
  // Expanded to include 7ths where common.
  static final Map<String, List<String>> keyChords = {
    'C': ['C', 'Dm', 'Em', 'F', 'G', 'Am'],
    'D': ['D', 'Em', 'F#m', 'G', 'A', 'Bm'],
    'E': ['E', 'F#m', 'G#m', 'A', 'B', 'C#m'],
    'F': ['F', 'Gm', 'Am', 'Bb', 'C', 'Dm'],
    'G': ['G', 'Am', 'Bm', 'C', 'D', 'Em'],
    'A': ['A', 'Bm', 'C#m', 'D', 'E', 'F#m'],
    'B': ['B', 'C#m', 'D#m', 'E', 'F#', 'G#m'],
  };

  static final List<ChordModel> chords = [
    // --- C Major Key Chords ---
    const ChordModel(
      name: 'C',
      displayName: 'C',
      fingerPositions: [
        [1, 1],
        [3, 2],
        [4, 3],
      ],
      openStrings: [true, false, true, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'Cmaj7',
      displayName: 'Cmaj7',
      fingerPositions: [
        [3, 2],
        [4, 3],
      ],
      openStrings: [true, true, true, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'Dm',
      displayName: 'Dm',
      fingerPositions: [
        [0, 1],
        [1, 3],
        [2, 2],
      ],
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'Dm7',
      displayName: 'Dm7',
      fingerPositions: [
        [0, 1],
        [1, 1],
        [2, 2],
      ],
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'Em',
      displayName: 'Em',
      fingerPositions: [
        [3, 2],
        [4, 2],
      ],
      openStrings: [true, true, true, false, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'Em7',
      displayName: 'Em7',
      fingerPositions: [
        [4, 2],
      ],
      openStrings: [true, true, true, true, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'F',
      displayName: 'F',
      fingerPositions: [
        [0, 1],
        [1, 1],
        [2, 2],
        [3, 3],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'Fmaj7',
      displayName: 'Fmaj7',
      fingerPositions: [
        [1, 1],
        [2, 2],
        [3, 3],
      ],
      openStrings: [true, false, false, false, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'G',
      displayName: 'G',
      fingerPositions: [
        [0, 3],
        [4, 2],
        [5, 3],
      ],
      openStrings: [false, true, true, true, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'G7',
      displayName: 'G7',
      fingerPositions: [
        [0, 1],
        [4, 2],
        [5, 3],
      ],
      openStrings: [false, true, true, true, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'Gmaj7',
      displayName: 'Gmaj7',
      fingerPositions: [
        [0, 2],
        [4, 2],
        [5, 3],
      ],
      openStrings: [false, true, true, true, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'Am',
      displayName: 'Am',
      fingerPositions: [
        [1, 1],
        [2, 2],
        [3, 2],
      ],
      openStrings: [true, false, false, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'Am7',
      displayName: 'Am7',
      fingerPositions: [
        [1, 1],
        [3, 2],
      ],
      openStrings: [true, false, true, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'Bdim',
      displayName:
          'Bdim', // Usually played as X2343X or similar, simplified as power chord or triad
      fingerPositions: [
        [1, 3],
        [2, 4],
        [3, 3],
        [4, 2],
      ], // Bm7b5 voicing actually (x2323x is better). Let's use x2343x (Bdim triad ish). Or simpler: x20101 (G7/B).
      // Let's use x2323x (Bm7b5) as standard vii in Major.
      // x-2(1)-3(3)-2(2)-3(4)-x
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [true, false, false, false, false, true],
      chordType: 'diminished',
    ),

    // --- D Major Additional ---
    const ChordModel(
      name: 'D',
      displayName: 'D',
      fingerPositions: [
        [0, 2],
        [1, 3],
        [2, 2],
      ],
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'Dmaj7',
      displayName: 'Dmaj7',
      fingerPositions: [
        [0, 2],
        [1, 2],
        [2, 2],
      ], // Barre 2nd fret top 3
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'D7',
      displayName: 'D7',
      fingerPositions: [
        [0, 2],
        [1, 1],
        [2, 2],
      ],
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'F#m',
      displayName: 'F#m',
      fingerPositions: [
        [0, 2],
        [1, 2],
        [2, 2],
        [3, 4],
        [4, 4],
        [5, 2],
      ], // Barre 2nd
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'F#m7',
      displayName: 'F#m7',
      fingerPositions: [
        [0, 2],
        [1, 2],
        [2, 2],
        [3, 2],
        [4, 4],
        [5, 2],
      ], // Barre 2nd, lift pinky
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'Bm',
      displayName: 'Bm',
      fingerPositions: [
        [0, 2],
        [1, 3],
        [2, 4],
        [3, 4],
        [4, 2],
      ], // Barre 2nd
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'Bm7',
      displayName: 'Bm7',
      fingerPositions: [
        [0, 2],
        [1, 3],
        [2, 2],
        [3, 4],
        [4, 2],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'A',
      displayName: 'A',
      fingerPositions: [
        [1, 2],
        [2, 2],
        [3, 2],
      ],
      openStrings: [true, false, false, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'A7',
      displayName: 'A7',
      fingerPositions: [
        [1, 2],
        [3, 2],
      ],
      openStrings: [true, false, true, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'Amaj7',
      displayName: 'Amaj7',
      fingerPositions: [
        [1, 2],
        [2, 1],
        [3, 2],
      ],
      openStrings: [true, false, false, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'C#dim',
      displayName: 'C#dim', // x4565x (C#m7b5)
      fingerPositions: [
        [1, 5],
        [2, 4],
        [3, 5],
        [4, 4],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [true, false, false, false, false, true],
      chordType: 'diminished',
    ),

    // --- E Major Additional ---
    const ChordModel(
      name: 'E',
      displayName: 'E',
      fingerPositions: [
        [2, 1],
        [3, 2],
        [4, 2],
      ],
      openStrings: [true, true, false, false, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'E7',
      displayName: 'E7',
      fingerPositions: [
        [2, 1],
        [4, 2],
      ],
      openStrings: [true, true, false, true, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'Emaj7',
      displayName: 'Emaj7',
      fingerPositions: [
        [2, 1],
        [3, 1],
        [4, 2],
      ],
      openStrings: [true, true, false, false, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'G#m',
      displayName: 'G#m',
      fingerPositions: [
        [0, 4],
        [1, 4],
        [2, 4],
        [3, 6],
        [4, 6],
        [5, 4],
      ], // Barre 4th
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'G#m7',
      displayName: 'G#m7',
      fingerPositions: [
        [0, 4],
        [1, 4],
        [2, 4],
        [3, 4],
        [4, 6],
        [5, 4],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'C#m',
      displayName: 'C#m',
      fingerPositions: [
        [0, 4],
        [1, 5],
        [2, 6],
        [3, 6],
        [4, 4],
      ], // Barre 4th
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'C#m7',
      displayName: 'C#m7',
      fingerPositions: [
        [0, 4],
        [1, 5],
        [2, 4],
        [3, 6],
        [4, 4],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'B',
      displayName: 'B',
      fingerPositions: [
        [0, 2],
        [1, 4],
        [2, 4],
        [3, 4],
        [4, 2],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'B7',
      displayName: 'B7',
      fingerPositions: [
        [0, 2],
        [2, 2],
        [3, 1],
        [4, 2],
      ],
      openStrings: [false, true, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'Bmaj7',
      displayName: 'Bmaj7',
      fingerPositions: [
        [0, 2],
        [1, 4],
        [2, 3],
        [3, 4],
        [4, 2],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'D#dim',
      displayName: 'D#dim', // x6787x
      fingerPositions: [
        [1, 7],
        [2, 8],
        [3, 7],
        [4, 6],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [true, false, false, false, false, true],
      chordType: 'diminished',
    ),

    // --- F Major Additional ---
    const ChordModel(
      name: 'Bb',
      displayName: 'Bb',
      fingerPositions: [
        [0, 1],
        [1, 3],
        [2, 3],
        [3, 3],
        [4, 1],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'Bbmaj7',
      displayName: 'Bbmaj7',
      fingerPositions: [
        [0, 1],
        [1, 3],
        [2, 2],
        [3, 3],
        [4, 1],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major7',
    ),
    const ChordModel(
      name: 'Gm',
      displayName: 'Gm',
      fingerPositions: [
        [0, 3],
        [1, 3],
        [2, 3],
        [3, 5],
        [4, 5],
        [5, 3],
      ], // Barre 3rd
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'Gm7',
      displayName: 'Gm7',
      fingerPositions: [
        [0, 3],
        [1, 3],
        [2, 3],
        [3, 3],
        [4, 5],
        [5, 3],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'C7',
      displayName: 'C7',
      fingerPositions: [
        [1, 1],
        [2, 3],
        [3, 2],
        [4, 3],
      ],
      openStrings: [true, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'Edim',
      displayName: 'Edim', // xx2323 (Em7b5) or 012020? xx2323 is standard
      fingerPositions: [
        [0, 3],
        [1, 2],
        [2, 3],
        [3, 2],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'diminished',
    ),

    // --- G Major Additional ---
    // G, Am, Bm, C, D, Em, F#dim
    const ChordModel(
      name: 'F#dim',
      displayName: 'F#dim', // 2x221x (F#m7b5)
      fingerPositions: [
        [1, 1],
        [2, 2],
        [3, 2],
        [5, 2],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [true, false, false, false, true, false],
      chordType: 'diminished',
    ),

    // --- A Major Additional ---
    // A, Bm, C#m, D, E, F#m, G#dim
    const ChordModel(
      name: 'G#dim',
      displayName: 'G#dim', // 4x443x
      fingerPositions: [
        [1, 3],
        [2, 4],
        [3, 4],
        [5, 4],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [true, false, false, false, true, false],
      chordType: 'diminished',
    ),

    // --- B Major Additional ---
    // B, C#m, D#m, E, F#, G#m, A#dim
    const ChordModel(
      name: 'D#m',
      displayName: 'D#m',
      fingerPositions: [
        [0, 6],
        [1, 7],
        [2, 8],
        [3, 8],
        [4, 6],
      ], // Barre 6th
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor',
    ),
    const ChordModel(
      name: 'D#m7',
      displayName: 'D#m7',
      fingerPositions: [
        [0, 6],
        [1, 7],
        [2, 6],
        [3, 8],
        [4, 6],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor7',
    ),
    const ChordModel(
      name: 'F#',
      displayName: 'F#',
      fingerPositions: [
        [0, 2],
        [1, 2],
        [2, 3],
        [3, 4],
        [4, 4],
        [5, 2],
      ], // Barre 2nd
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major',
    ),
    const ChordModel(
      name: 'F#7',
      displayName: 'F#7',
      fingerPositions: [
        [0, 2],
        [1, 2],
        [2, 3],
        [3, 2],
        [4, 4],
        [5, 2],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'dominant7',
    ),
    const ChordModel(
      name: 'A#dim',
      displayName: 'A#dim', // x1212x (A#dim7 full) or 6x665x (A#m7b5)
      fingerPositions: [
        [1, 2],
        [2, 1],
        [3, 2],
        [4, 1],
      ],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [true, false, false, false, false, true],
      chordType: 'diminished',
    ),
  ];

  static List<ChordModel> getRandomChords(int count, {String key = 'All'}) {
    List<ChordModel> pool;
    if (key == 'All' || !keyChords.containsKey(key)) {
      pool = List.from(chords);
    } else {
      final validNames = keyChords[key]!;
      pool = chords.where((c) => validNames.contains(c.name)).toList();
    }

    if (pool.isEmpty) return [];

    pool.shuffle();
    return pool.take(count).toList();
  }

  static List<ChordModel> getChordsByKey(String key) {
    if (key == 'All' || !keyChords.containsKey(key)) {
      return chords;
    }
    final validNames = keyChords[key]!;
    return chords.where((c) => validNames.contains(c.name)).toList();
  }
}
