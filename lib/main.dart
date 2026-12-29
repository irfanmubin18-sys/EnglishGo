import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/missions_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/profile_screen.dart';
import 'services/progress_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  try {
    final app = await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    debugPrint('================================');
    debugPrint('Firebase initialized successfully!');
    debugPrint('Project ID: ${app.options.projectId}');
    debugPrint('================================');
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
    debugPrint('Continuing with local storage.');
  }

  // Load existing local progress
  await ProgressService().load();

  debugPrint('Local progress loaded successfully!');

  runApp(const EnglishGOApp());
}

// ==========================================
// ENGLISHGO APPLICATION
// ==========================================

class EnglishGOApp extends StatelessWidget {
  const EnglishGOApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EnglishGO',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}

// ==========================================
// MAIN SCREEN
// ==========================================

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  final progress = ProgressService();

  // Change navigation tab
  void select(int value) {
    setState(() {
      index = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: progress,
        builder: (context, child) {
          return IndexedStack(
            index: index,
            children: [
              // HOME SCREEN
              HomeScreen(
                onStartLearning: () => select(1),
              ),

              // LEARN SCREEN
              LearnScreen(
                onLessonComplete: (title, score) {
                  progress.completeLesson(title, score);
                },
              ),

              // MISSIONS SCREEN
              MissionsScreen(
                active: index == 2,
                onLearn: () => select(1),
              ),

              // PROGRESS SCREEN
              ProgressScreen(
                completedLessons: progress.completedLessons,
                totalPoints: progress.totalPoints,
              ),

              // PROFILE SCREEN
              const ProfileScreen(),
            ],
          );
        },
      ),

      // ==========================================
      // BOTTOM NAVIGATION BAR
      // ==========================================

      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: select,
        labelBehavior:
            NavigationDestinationLabelBehavior.onlyShowSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_rounded),
            label: 'Missions',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_rounded),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}