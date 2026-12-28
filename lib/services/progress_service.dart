import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/lesson_progress.dart';
import '../data/lesson_data.dart';

class Mission {
  final String id, name, task;
  final int count, target, coins;
  const Mission(this.id, this.name, this.task, this.count, this.target, this.coins);
}

class ProgressService extends ChangeNotifier {
  static final _instance = ProgressService._();
  factory ProgressService() => _instance;
  ProgressService._() {
    _seed();
  }

  final _progress = <String, LessonProgress>{};
  final _days = <String, Set<String>>{};
  final _claimed = <String>{};
  static const _key = 'englishgo.progress.v1';
  final _store = SharedPreferencesAsync();
  Future<void> _writes = Future<void>.value();
  int _coins = 0;
  int get coins => _coins;
  bool saveFailed = false;
  bool _canWrite = false;

  void _seed() {
    for (final item in LessonData.lessons.entries) {
      _progress[item.key] = LessonProgress(
        lessonTitle: item.key, maxScore: item.value.length * 10,
      );
    }
  }

  Future<void> load() async {
    try {
      final raw = await _store.getString(_key);
      if (raw != null) {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        final scores = data['scores'] as Map<String, dynamic>;
        final restored = <String, LessonProgress>{};
        for (final title in _progress.keys) {
          if (scores[title] != null) {
            restored[title] = LessonProgress.fromMap(scores[title] as Map<String, dynamic>);
          }
        }
        final history = (data['days'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, Set<String>.from(value as List)),
        );
        final claims = Set<String>.from(data['claimed'] as List);
        _coins = data['coins'] as int;
        _progress.addAll(restored);
        _days.addAll(history);
        _claimed.addAll(claims);
      }
      _canWrite = true;
    } catch (error) {
      saveFailed = true;
      debugPrint('Progress load failed: $error');
    }
  }

  void _save() {
    if (!_canWrite) return;
    final snapshot = jsonEncode({
      'scores': exportProgress(),
      'days': _days.map((key, value) => MapEntry(key, value.toList())),
      'claimed': _claimed.toList(),
      'coins': _coins,
    });
    _writes = _writes.then((_) async {
      final old = saveFailed;
      try {
        await _store.setString(_key, snapshot);
        saveFailed = false;
      } catch (error) {
        saveFailed = true;
        debugPrint('Progress save failed: $error');
      }
      if (old != saveFailed) notifyListeners();
    });
  }

  List<LessonProgress> get allProgress => List.unmodifiable(_progress.values);
  int get totalLessons => _progress.length;
  int get completedLessons => allProgress.where((p) => p.isCompleted).length;
  int get totalPoints => allProgress.fold<int>(0, (n,p) => n + p.bestScore);
  int get totalStars => allProgress.fold<int>(0, (n,p) => n + p.stars);
  int get totalAttempts => allProgress.fold<int>(0, (n,p) => n + p.attempts);
  double get overallProgress => totalLessons == 0 ? 0 : completedLessons / totalLessons;
  LessonProgress? getLessonProgress(String title) => _progress[title];
  bool isLessonCompleted(String title) => _progress[title]?.isCompleted ?? false;
  int getLessonStars(String title) => _progress[title]?.stars ?? 0;
  bool get hasFirstStep => completedLessons >= 1;
  bool get hasSabahExplorer => completedLessons >= 3;
  bool get hasMountainMaster => totalLessons > 0 && completedLessons == totalLessons;
  bool get hasStarCollector => totalPoints >= 100;
  int get unlockedAchievements => [
    hasFirstStep, hasSabahExplorer, hasMountainMaster, hasStarCollector,
  ].where((v) => v).length;
  Map<String, dynamic> exportProgress() =>
      _progress.map((key, value) => MapEntry(key, value.toMap()));

  // Use the calendar date in Sabah (UTC+8), even on other devices.
  DateTime get _today {
    final t = DateTime.now().toUtc().add(const Duration(hours: 8));
    return DateTime.utc(t.year, t.month, t.day);
  }
  String _date(DateTime d) => d.toIso8601String().substring(0, 10);

  int completeLesson(String title, int score) {
    final old = _progress[title];
    if (old == null) return 0;
    final updated = old.updateScore(score);
    _progress[title] = updated;
    _days.putIfAbsent(_date(_today), () => <String>{}).add(title);
    _save();
    notifyListeners();
    return updated.bestScore - old.bestScore;
  }

  int get streak {
    var d = _today;
    const day = Duration(days: 1);
    if (!_days.containsKey(_date(d))) d = d.subtract(day);
    var n = 0;
    while (_days.containsKey(_date(d))) {
      n++;
      d = d.subtract(day);
    }
    return n;
  }

  List<Mission> get missions {
    final today = _today;
    final key = _date(today);
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final weekly = <String>{};
    for (var i = 0; i < today.weekday; i++) {
      weekly.addAll(_days[_date(monday.add(Duration(days: i)))] ?? const <String>{});
    }
    final daily = _days[key] ?? const <String>{};
    return [
      Mission('daily-$key', 'Morning Dew', 'Finish any quiz today', daily.length, 1, 10),
      Mission('listen-$key', 'Kinarut Sounds', 'Finish Listen & Learn today',
          daily.contains('Listen & Learn') ? 1 : 0, 1, 15),
      Mission('week-${_date(monday)}', 'Sabah Trail', 'Finish 3 different lessons this week',
          weekly.length, 3, 40),
      Mission('first', 'First Step', 'Finish your first lesson', completedLessons, 1, 20),
      Mission('explorer', 'Sabah Explorer', 'Finish 3 different lessons', completedLessons, 3, 50),
      Mission('champion', 'Mountain Master', 'Finish every lesson', completedLessons, totalLessons, 100),
      Mission('collector', 'Star Collector', 'Earn 100 quiz points', totalPoints, 100, 30),
    ];
  }

  bool claimed(String id) => _claimed.contains(id);
  int claim(String id) {
    for (final m in missions) {
      if (m.id != id || m.target <= 0 || m.count < m.target) continue;
      if (!_claimed.add(id)) return 0;
      _coins += m.coins;
      _save();
      notifyListeners();
      return m.coins;
    }
    return 0;
  }

  void resetProgress() {
    _days.clear();
    _claimed.clear();
    _coins = 0;
    _progress.clear();
    _seed();
    _save();
    notifyListeners();
  }
}
