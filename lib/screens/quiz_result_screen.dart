import 'package:flutter/material.dart';
import '../models/lesson_progress.dart';
import '../theme/app_theme.dart';
import '../widget/mascot_widget.dart';

class QuizResultScreen extends StatelessWidget {
  final String lessonTitle;
  final int score;
  final int maxScore;
  final int hearts;
  final int bestScore;
  final int earnedPoints;
  final int attempts;
  final VoidCallback onRestart;

  const QuizResultScreen({
    super.key,
    required this.lessonTitle,
    required this.score,
    required this.maxScore,
    required this.hearts,
    required this.bestScore,
    required this.earnedPoints,
    required this.attempts,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    // Rate this attempt separately from the saved personal best.
    final stars = LessonProgress(
      lessonTitle: lessonTitle,
      bestScore: score,
      maxScore: maxScore,
    ).stars;

    const messages = [
      'Jangan risau bah!',
      'Good effort!',
      'Bagus bah!',
      'Hebat bah!',
    ];
    const tips = [
      'Read the examples and try again.',
      'Keep practising. You can do it!',
      'Almost perfect! Try for three stars.',
      'You got every answer right!',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF0),
      appBar: AppBar(
        title: const Text('Adventure Complete!'),
        backgroundColor: AppColors.darkGreen,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(
                    child: _PopIn(child: MascotWidget(size: 138)),
                  ),
                  Text(
                    messages[stars],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.darkGreen,
                      fontWeight: FontWeight.w900,
                      fontSize: 30,
                    ),
                  ),
                  Text(tips[stars], textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  Semantics(
                    label: '$stars out of 3 stars',
                    excludeSemantics: true,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        return Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: _PopIn(
                              delay: (index + 1) * 160,
                              child: Icon(
                                index < stars
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                color: index < stars
                                    ? const Color(0xFFFFB300)
                                    : const Color(0xFF84958E),
                                size: index == 1 ? 82 : 64,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE9B5),
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: AppColors.yellow, width: 3),
                      boxShadow: const [
                        BoxShadow(color: Color(0xFFE8B744), offset: Offset(0, 5)),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(lessonTitle, textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleLarge),
                        TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0, end: score.toDouble()),
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 900),
                          builder: (context, value, child) => Text(
                            '${value.round()} / $maxScore',
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: AppColors.darkGreen,
                            ),
                          ),
                        ),
                        Text(
                          '+$earnedPoints points earned',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        if (attempts > 1 && earnedPoints > 0)
                          const Text('🎉 New personal best!'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _stat('🏆', 'Best score', bestScore, const Color(0xFFDFF6EA)),
                      _stat('🎯', 'Attempts', attempts, const Color(0xFFDDEEFF)),
                      _stat('❤️', 'Hearts', hearts, const Color(0xFFFFE1DC)),
                    ],
                  ),
                  const SizedBox(height: 22),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: AppColors.darkGreen),
                    onPressed: onRestart,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('PLAY AGAIN'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.menu_book_rounded),
                    label: const Text('BACK TO LESSON'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _stat(String emoji, String label, int value, Color color) {
    return Container(
      constraints: const BoxConstraints(minWidth: 96),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          Text('$value', style: const TextStyle(
            fontWeight: FontWeight.w900, fontSize: 22,
          )),
          Text(label),
        ],
      ),
    );
  }
}

class _PopIn extends StatelessWidget {
  final Widget child;
  final int delay;
  const _PopIn({required this.child, this.delay = 0});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final length = delay + 650;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: length),
      curve: Interval(delay / length, 1, curve: Curves.elasticOut),
      builder: (context, scale, child) => Transform.scale(
        scale: scale,
        child: child,
      ),
      child: child,
    );
  }
}
