class LessonProgress {
  final String lessonTitle;
  final int bestScore;
  final int latestScore;
  final int maxScore;
  final int attempts;
  final DateTime? lastPlayed;

  const LessonProgress({
    required this.lessonTitle,
    this.bestScore = 0,
    this.latestScore = 0,
    this.maxScore = 30,
    this.attempts = 0,
    this.lastPlayed,
  });

  bool get isCompleted => attempts > 0;

  double get percentage {
    if (maxScore <= 0) return 0;

    return (bestScore / maxScore)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  int get stars {
    if (percentage >= 1.0) {
      return 3;
    } else if (percentage >= 2 / 3) {
      return 2;
    } else if (percentage >= 1 / 3) {
      return 1;
    }

    return 0;
  }

  LessonProgress updateScore(int score) {
    final validScore = score.clamp(0, maxScore).toInt();

    return LessonProgress(
      lessonTitle: lessonTitle,
      bestScore: validScore > bestScore
          ? validScore
          : bestScore,
      latestScore: validScore,
      maxScore: maxScore,
      attempts: attempts + 1,
      lastPlayed: DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'lessonTitle': lessonTitle,
      'bestScore': bestScore,
      'latestScore': latestScore,
      'maxScore': maxScore,
      'attempts': attempts,
      'lastPlayed': lastPlayed?.toIso8601String(),
    };
  }

  factory LessonProgress.fromMap(
    Map<String, dynamic> map,
  ) {
    return LessonProgress(
      lessonTitle: map['lessonTitle'] as String,
      bestScore: (map['bestScore'] as num?)?.toInt() ?? 0,
      latestScore: (map['latestScore'] as num?)?.toInt() ?? 0,
      maxScore: (map['maxScore'] as num?)?.toInt() ?? 30,
      attempts: (map['attempts'] as num?)?.toInt() ?? 0,
      lastPlayed: map['lastPlayed'] is String
          ? DateTime.tryParse(map['lastPlayed'] as String)
          : null,
    );
  }
}