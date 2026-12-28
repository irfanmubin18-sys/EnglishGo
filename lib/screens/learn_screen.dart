import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import '../widget/adventure_path.dart';
import '../widget/lesson_node.dart';
import '../widget/mascot_widget.dart';
import 'lesson_intro_screen.dart';

class LearnScreen extends StatelessWidget {
  final void Function(String title, int score) onLessonComplete;

  const LearnScreen({super.key, required this.onLessonComplete});

  static const icons = {
    'My First Words': '🍎',
    'Fun with Grammar': '✏️',
    'Little Readers': '📖',
    'Listen & Learn': '🎧',
    'Animals of Sabah': '🐘',
    'My Village': '🏡',
  };

  @override
  Widget build(BuildContext context) {
    final service = ProgressService();
    return Scaffold(
      backgroundColor: const Color(0xFFC9ED9E),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: service,
          builder: (context, child) {
            final records = service.allProgress;
            final next = records.indexWhere((item) => !item.isCompleted);
            final done = service.completedLessons;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 580),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final nodeWidth = (width * .51).clamp(158.0, 215.0)
                        .toDouble().clamp(0.0, width).toDouble();
                    double center(int i) {
                      final span = (width - nodeWidth) * .38;
                      return width / 2 + (i.isEven ? -span : span);
                    }

                    return ListView(
                      key: const PageStorageKey<String>('sabah-trail'),
                      padding: const EdgeInsets.only(bottom: 24),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: const BoxDecoration(
                            color: Color(0xFF145D50),
                            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Sabah Adventure', style: TextStyle(
                                      fontSize: 23, color: Colors.white, fontWeight: FontWeight.w900,
                                    )),
                                    const SizedBox(height: 8),
                                    Text('$done/${records.length} lessons   ⭐ ${service.totalStars}/${records.length * 3}',
                                        style: const TextStyle(color: Colors.white)),
                                    const SizedBox(height: 10),
                                    LinearProgressIndicator(
                                      value: service.overallProgress,
                                      minHeight: 9,
                                      color: const Color(0xFFFFD451),
                                      backgroundColor: Colors.white24,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ],
                                ),
                              ),
                              if (width > 310) const MascotWidget(size: 82),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            records.isEmpty ? 'No lessons yet'
                                : next == -1 ? 'Hebat bah! All lessons done!'
                                : 'Jom bah! Tap any lesson to play.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800, color: Color(0xFF154E40),
                            ),
                          ),
                        ),
                        for (int i = 0; i < records.length; i++)
                          CustomPaint(
                            painter: AdventurePath(
                              index: i,
                              x: center(i),
                              nextX: i + 1 < records.length ? center(i + 1) : null,
                              done: records[i].isCompleted,
                              previousDone: i > 0 && records[i - 1].isCompleted,
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: center(i) - nodeWidth / 2,
                                right: width - center(i) - nodeWidth / 2,
                                bottom: 34,
                              ),
                              child: LessonNode(
                                number: i + 1,
                                title: records[i].lessonTitle,
                                emoji: icons[records[i].lessonTitle] ?? '📚',
                                stars: records[i].stars,
                                completed: records[i].isCompleted,
                                suggested: i == next,
                                onTap: () {
                                  Navigator.push<void>(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (context) => LessonIntroScreen(
                                        title: records[i].lessonTitle,
                                        onLessonComplete: onLessonComplete,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
