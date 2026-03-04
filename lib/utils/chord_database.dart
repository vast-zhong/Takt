import '../models/chord_model.dart';

class ChordDatabase {
  static final List<ChordModel> chords = [
    // C Major
    const ChordModel(
      name: 'C',
      displayName: 'C大调',
      fingerPositions: [[1, 1], [3, 2], [4, 3]], // [stringIndex(0-5), fret] 0 is high E, 5 is low E. Let's standardize: 0=High E (1st string), 5=Low E (6th string)
      // Actually, typically in data: 0=Low E (6th string), 5=High E (1st string) is more intuitive for array mapping?
      // Let's use standard guitar string numbering: 1=High E, 6=Low E.
      // But for list index: 0=High E, 5=Low E seems to be the convention in the architecture doc example:
      // [[0,1], [1,2], ...]. Let's assume 0 is High E (1st string) and 5 is Low E (6th string).
      // Wait, the architecture doc example: C Major: [[0,1], [1,2], [0,3]...]
      // C Major standard open:
      // High E (1st): Open
      // B (2nd): 1st fret (Index) -> [1, 1]
      // G (3rd): Open
      // D (4th): 2nd fret (Middle) -> [3, 2]
      // A (5th): 3rd fret (Ring) -> [4, 3]
      // Low E (6th): Muted/Open (usually Muted or G base). Let's say Muted.
      // So indices:
      // 0 (High E): Open
      // 1 (B): 1st fret
      // 2 (G): Open
      // 3 (D): 2nd fret
      // 4 (A): 3rd fret
      // 5 (Low E): Muted
      
      // fingerPositions format: List<List<int>>. Let's use [stringIndex, fret].
      // stringIndex: 0=High E, 1=B, 2=G, 3=D, 4=A, 5=Low E
      openStrings: [true, false, true, false, false, false], 
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major',
    ),
    
    // Am
    const ChordModel(
      name: 'Am',
      displayName: 'A小调',
      fingerPositions: [[1, 1], [2, 2], [3, 2]],
      openStrings: [true, false, false, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'minor',
    ),

    // G Major
    const ChordModel(
      name: 'G',
      displayName: 'G大调',
      fingerPositions: [[0, 3], [4, 2], [5, 3]],
      openStrings: [false, true, true, true, false, false],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major',
    ),

    // F Major (Barre) - Simplified for now or Full
    // Let's do small F: xx3211
    const ChordModel(
      name: 'F',
      displayName: 'F大调',
      fingerPositions: [[0, 1], [1, 1], [2, 2], [3, 3]],
      openStrings: [false, false, false, false, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'major',
    ),
    
    // Em
    const ChordModel(
      name: 'Em',
      displayName: 'E小调',
      fingerPositions: [[3, 2], [4, 2]],
      openStrings: [true, true, true, false, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'minor',
    ),

    // D Major
    const ChordModel(
      name: 'D',
      displayName: 'D大调',
      fingerPositions: [[0, 2], [1, 3], [2, 2]],
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'major',
    ),
     // Dm
    const ChordModel(
      name: 'Dm',
      displayName: 'D小调',
      fingerPositions: [[0, 1], [1, 3], [2, 2]],
      openStrings: [false, false, false, true, false, false],
      mutedStrings: [false, false, false, false, true, true],
      chordType: 'minor',
    ),

    // E Major
    const ChordModel(
      name: 'E',
      displayName: 'E大调',
      fingerPositions: [[2, 1], [3, 2], [4, 2]],
      openStrings: [true, true, false, false, false, true],
      mutedStrings: [false, false, false, false, false, false],
      chordType: 'major',
    ),
    
    // A Major
    const ChordModel(
      name: 'A',
      displayName: 'A大调',
      fingerPositions: [[1, 2], [2, 2], [3, 2]],
      openStrings: [true, false, false, false, true, false],
      mutedStrings: [false, false, false, false, false, true],
      chordType: 'major',
    ),
  ];

  static List<ChordModel> getRandomChords(int count) {
    List<ChordModel> pool = List.from(chords);
    pool.shuffle();
    return pool.take(count).toList();
  }
}
