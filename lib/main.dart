import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/chord_provider.dart';
import 'providers/metronome_provider.dart';
import 'providers/practice_provider.dart';
import 'services/audio_service.dart';
import 'services/metronome_service.dart';
import 'services/storage_service.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/statistics_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Services
  final audioService = AudioService();
  await audioService.init();

  final storageService = StorageService();
  await storageService.init();

  final metronomeEngine = MetronomeEngine(audioService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MetronomeProvider>(
          create: (_) => MetronomeProvider(metronomeEngine, storageService),
        ),
        ChangeNotifierProvider<PracticeProvider>(
          create: (_) => PracticeProvider(storageService),
        ),
        ChangeNotifierProxyProvider2<
          MetronomeProvider,
          PracticeProvider,
          ChordProvider
        >(
          create: (_) => ChordProvider(),
          update: (_, metronome, practice, chord) {
            chord?.setMetronomeProvider(metronome);
            chord?.setPracticeProvider(practice);
            return chord!;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chord Trainer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFE67E22), // Orange
        scaffoldBackgroundColor: const Color(0xFF2C3E50), // Dark Blue Grey
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE67E22),
          secondary: Color(0xFFE67E22),
          surface: Color(0xFF34495E),
        ),
        textTheme: Theme.of(
          context,
        ).textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const StatisticsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: const Color(0xFF34495E),
        selectedItemColor: const Color(0xFFE67E22),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: '训练'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: '统计'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: '设置'),
        ],
      ),
    );
  }
}
