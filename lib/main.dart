import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/missions_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/profile_screen.dart';
import 'services/progress_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ProgressService().load();
  runApp(const EnglishGOApp());
}

class EnglishGOApp extends StatelessWidget {
  const EnglishGOApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'EnglishGO',
    theme: AppTheme.lightTheme,
    debugShowCheckedModeBanner: false,
    home: const MainScreen(),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;
  final progress = ProgressService();

  void select(int value) => setState(() => index = value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: progress,
        builder: (context, child) => IndexedStack(
          index: index,
          children: [
            HomeScreen(onStartLearning: () => select(1)),
            LearnScreen(onLessonComplete: (title, score) {
              progress.completeLesson(title, score);
            }),
            MissionsScreen(active: index == 2, onLearn: () => select(1)),
            ProgressScreen(
              completedLessons: progress.completedLessons,
              totalPoints: progress.totalPoints,
            ),
            const ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: select,
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.map_rounded), label: 'Learn'),
          NavigationDestination(icon: Icon(Icons.flag_rounded), label: 'Missions'),
          NavigationDestination(icon: Icon(Icons.bar_chart_rounded), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
