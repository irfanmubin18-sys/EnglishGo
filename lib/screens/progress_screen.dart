import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widget/mascot_widget.dart';
import 'lesson_intro_screen.dart';

class ProgressScreen extends StatelessWidget {
  final int completedLessons;
  final int totalPoints;

  const ProgressScreen({
    super.key,
    required this.completedLessons,
    required this.totalPoints,
  });

  static const _icons = {
    'My First Words': '🍎',
    'Fun with Grammar': '✏️',
    'Little Readers': '📖',
    'Listen & Learn': '🎧',
    'Animals of Sabah': '🐘',
    'My Village': '🏡',
  };

  @override
  Widget build(BuildContext context) {
    // MainScreen already listens to ProgressService and rebuilds this tab.
    final service = ProgressService();
    final lessons = service.allProgress;
    final total = lessons.length;
    final ratio = total == 0 ? 0.0 : completedLessons / total;
    final heading = Theme.of(context).textTheme.titleLarge;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF0),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: ListView(
              key: const PageStorageKey<String>('progress'),
              padding: const EdgeInsets.all(16),
              children: [
                Text('My Sabah Adventure', style: heading),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.darkGreen,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              completedLessons == 0
                                  ? 'Jom mula bah!'
                                  : completedLessons == total
                                      ? 'All lessons done! Hebat bah!'
                                      : 'Keep going, Explorer!',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const MascotWidget(size: 88),
                        ],
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: ratio.clamp(0.0, 1.0).toDouble(),
                        minHeight: 12,
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.yellow,
                        backgroundColor: Colors.white24,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$completedLessons of $total lessons done • ${(ratio * 100).round()}%',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _stat('⭐', '${service.totalStars}/${total * 3} stars'),
                    _stat('🏆', '$totalPoints points'),
                    _stat('🎯', '${service.totalAttempts} tries'),
                  ],
                ),
                const SizedBox(height: 24),
                Text('My lessons', style: heading),
                const Text('Tap a lesson to learn or try again.'),
                const SizedBox(height: 10),
                for (final lesson in lessons)
                  Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Text(
                        _icons[lesson.lessonTitle] ?? '📚',
                        style: const TextStyle(fontSize: 28),
                      ),
                      title: Text(lesson.lessonTitle,
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (lesson.isCompleted) ...[
                            Text('Best ${lesson.bestScore}/${lesson.maxScore}'),
                            Text('Last ${lesson.latestScore}/${lesson.maxScore} • Tries ${lesson.attempts}'),
                          ] else
                            const Text('Ready to start'),
                          Semantics(
                            label: '${lesson.stars} of 3 stars',
                            excludeSemantics: true,
                            child: Wrap(
                              children: List.generate(3, (i) => Icon(
                                i < lesson.stars ? Icons.star_rounded : Icons.star_outline_rounded,
                                color: i < lesson.stars
                                    ? const Color(0xFFE49A00)
                                    : Colors.blueGrey,
                              )),
                            ),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        lesson.isCompleted ? Icons.replay_rounded : Icons.play_circle,
                        color: AppColors.darkGreen,
                      ),
                      onTap: () {
                        Navigator.push<void>(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => LessonIntroScreen(
                              title: lesson.lessonTitle,
                              onLessonComplete: (title, score) {
                                service.completeLesson(title, score);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 12),
                Text('My badges • ${service.unlockedAchievements}/4', style: heading),
                _badge('🥾', 'First Step', 'Finish 1 lesson', service.hasFirstStep),
                _badge('🧭', 'Sabah Explorer', 'Finish 3 different lessons', service.hasSabahExplorer),
                _badge('🏔️', 'Mountain Master', 'Finish all $total lessons', service.hasMountainMaster),
                _badge('⭐', 'Star Collector', 'Earn 100 points', service.hasStarCollector),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _stat(String icon, String text) {
    return Chip(
      backgroundColor: const Color(0xFFFFEAB5),
      side: BorderSide.none,
      label: Text('$icon $text', style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _badge(String icon, String title, String goal, bool unlocked) {
    return Card(
      color: unlocked ? const Color(0xFFDFF6EA) : const Color(0xFFECEFF1),
      child: ListTile(
        leading: Text(icon, style: const TextStyle(fontSize: 28)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(unlocked ? 'Unlocked! • $goal' : goal),
        trailing: Icon(
          unlocked ? Icons.check_circle : Icons.lock_outline,
          semanticLabel: unlocked ? 'Unlocked' : 'Locked',
          color: unlocked ? AppColors.darkGreen : Colors.blueGrey,
        ),
      ),
    );
  }
}
