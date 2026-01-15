import 'package:flutter/material.dart';
import '../models/anxiety_log.dart';
import '../models/practice_session.dart';
import '../models/achievement.dart';
import '../services/storage_service.dart';

class ProgressProvider extends ChangeNotifier {
  List<AnxietyLog> _anxietyLogs = [];
  List<PracticeSession> _practiceSessions = [];
  List<Achievement> _achievements = [];
  int _totalBreathingExercises = 0;

  ProgressProvider() {
    _loadData();
  }

  // Getters
  List<AnxietyLog> get anxietyLogs => _anxietyLogs;
  List<PracticeSession> get practiceSessions => _practiceSessions;
  List<Achievement> get achievements => _achievements;
  int get totalBreathingExercises => _totalBreathingExercises;

  List<Achievement> get unlockedAchievements =>
      _achievements.where((a) => a.unlocked).toList();

  List<Achievement> get lockedAchievements =>
      _achievements.where((a) => !a.unlocked).toList();

  Future<void> _loadData() async {
    _anxietyLogs = await StorageService.getAnxietyLogs();
    _practiceSessions = await StorageService.getPracticeSessions();
    _achievements = await StorageService.getAchievements();
    _totalBreathingExercises =
        await StorageService.getTotalBreathingExercises();

    // Initialize default achievements if none exist
    if (_achievements.isEmpty) {
      _achievements = _getDefaultAchievements();
      await StorageService.saveAchievements(_achievements);
    }

    notifyListeners();
  }

  Future<void> addAnxietyLog(AnxietyLog log) async {
    _anxietyLogs.add(log);
    await StorageService.saveAnxietyLogs(_anxietyLogs);
    await _checkAchievements();
    notifyListeners();
  }

  Future<void> addPracticeSession(PracticeSession session) async {
    _practiceSessions.add(session);
    await StorageService.savePracticeSessions(_practiceSessions);
    await _checkAchievements();
    notifyListeners();
  }

  Future<void> incrementBreathingExercises() async {
    _totalBreathingExercises++;
    await StorageService.saveTotalBreathingExercises(_totalBreathingExercises);
    await _checkAchievements();
    notifyListeners();
  }

  Future<void> _checkAchievements() async {
    bool updated = false;

    for (var achievement in _achievements) {
      if (achievement.unlocked) continue;

      int currentValue = 0;

      switch (achievement.type) {
        case 'practice':
          currentValue = _practiceSessions.length;
          break;
        case 'breathing':
          currentValue = _totalBreathingExercises;
          break;
        case 'logs':
          currentValue = _anxietyLogs.length;
          break;
      }

      if (currentValue >= achievement.targetValue) {
        final index = _achievements.indexOf(achievement);
        _achievements[index] = achievement.copyWith(
          unlocked: true,
          unlockedAt: DateTime.now(),
          currentValue: currentValue,
        );
        updated = true;
      } else {
        final index = _achievements.indexOf(achievement);
        _achievements[index] = achievement.copyWith(
          currentValue: currentValue,
        );
      }
    }

    if (updated) {
      await StorageService.saveAchievements(_achievements);
      notifyListeners();
    }
  }

  List<AnxietyLog> getLogsForDateRange(DateTime start, DateTime end) {
    return _anxietyLogs
        .where((log) =>
            log.timestamp.isAfter(start) && log.timestamp.isBefore(end))
        .toList();
  }

  List<PracticeSession> getSessionsForDateRange(
      DateTime start, DateTime end) {
    return _practiceSessions
        .where((session) =>
            session.timestamp.isAfter(start) &&
            session.timestamp.isBefore(end))
        .toList();
  }

  double getAverageAnxietyLevel() {
    if (_anxietyLogs.isEmpty) return 0;
    final sum =
        _anxietyLogs.fold<int>(0, (prev, log) => prev + log.anxietyLevel);
    return sum / _anxietyLogs.length;
  }

  List<Achievement> _getDefaultAchievements() {
    return [
      Achievement(
        id: '1',
        title: 'First Steps',
        description: 'Complete your first practice call',
        icon: '🎯',
        targetValue: 1,
        type: 'practice',
      ),
      Achievement(
        id: '2',
        title: 'Practice Makes Perfect',
        description: 'Complete 10 practice calls',
        icon: '⭐',
        targetValue: 10,
        type: 'practice',
      ),
      Achievement(
        id: '3',
        title: 'Call Master',
        description: 'Complete 50 practice calls',
        icon: '🏆',
        targetValue: 50,
        type: 'practice',
      ),
      Achievement(
        id: '4',
        title: 'Breathe Easy',
        description: 'Complete 5 breathing exercises',
        icon: '🌬️',
        targetValue: 5,
        type: 'breathing',
      ),
      Achievement(
        id: '5',
        title: 'Zen Master',
        description: 'Complete 25 breathing exercises',
        icon: '🧘',
        targetValue: 25,
        type: 'breathing',
      ),
      Achievement(
        id: '6',
        title: 'Self-Aware',
        description: 'Log your anxiety 7 times',
        icon: '📊',
        targetValue: 7,
        type: 'logs',
      ),
      Achievement(
        id: '7',
        title: 'Tracking Progress',
        description: 'Log your anxiety 30 times',
        icon: '📈',
        targetValue: 30,
        type: 'logs',
      ),
    ];
  }
}
