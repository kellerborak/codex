import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/anxiety_log.dart';
import '../models/call_script.dart';
import '../models/practice_session.dart';
import '../models/achievement.dart';

class StorageService {
  static const String _userBox = 'user_data';
  static const String _logsBox = 'anxiety_logs';
  static const String _scriptsBox = 'call_scripts';
  static const String _sessionsBox = 'practice_sessions';
  static const String _achievementsBox = 'achievements';

  static late Box _userDataBox;
  static late Box _logsBoxInstance;
  static late Box _scriptsBoxInstance;
  static late Box _sessionsBoxInstance;
  static late Box _achievementsBoxInstance;

  static Future<void> init() async {
    _userDataBox = await Hive.openBox(_userBox);
    _logsBoxInstance = await Hive.openBox(_logsBox);
    _scriptsBoxInstance = await Hive.openBox(_scriptsBox);
    _sessionsBoxInstance = await Hive.openBox(_sessionsBox);
    _achievementsBoxInstance = await Hive.openBox(_achievementsBox);
  }

  // User Data Methods
  static Future<String> getUserName() async {
    return _userDataBox.get('user_name', defaultValue: '');
  }

  static Future<void> saveUserName(String name) async {
    await _userDataBox.put('user_name', name);
  }

  static Future<int> getCurrentStreak() async {
    return _userDataBox.get('current_streak', defaultValue: 0);
  }

  static Future<void> saveCurrentStreak(int streak) async {
    await _userDataBox.put('current_streak', streak);
  }

  static Future<int> getLongestStreak() async {
    return _userDataBox.get('longest_streak', defaultValue: 0);
  }

  static Future<void> saveLongestStreak(int streak) async {
    await _userDataBox.put('longest_streak', streak);
  }

  static Future<DateTime?> getLastActivityDate() async {
    final timestamp = _userDataBox.get('last_activity_date');
    if (timestamp == null) return null;
    return DateTime.parse(timestamp);
  }

  static Future<void> saveLastActivityDate(DateTime date) async {
    await _userDataBox.put('last_activity_date', date.toIso8601String());
  }

  static Future<bool> getNotificationsEnabled() async {
    return _userDataBox.get('notifications_enabled', defaultValue: true);
  }

  static Future<void> saveNotificationsEnabled(bool enabled) async {
    await _userDataBox.put('notifications_enabled', enabled);
  }

  static Future<bool> getVoiceCommandsEnabled() async {
    return _userDataBox.get('voice_commands_enabled', defaultValue: false);
  }

  static Future<void> saveVoiceCommandsEnabled(bool enabled) async {
    await _userDataBox.put('voice_commands_enabled', enabled);
  }

  static Future<bool> getAutoMuteEnabled() async {
    return _userDataBox.get('auto_mute_enabled', defaultValue: false);
  }

  static Future<void> saveAutoMuteEnabled(bool enabled) async {
    await _userDataBox.put('auto_mute_enabled', enabled);
  }

  static Future<List<String>> getBlockedTimeSlots() async {
    final slots = _userDataBox.get('blocked_time_slots');
    if (slots == null) return [];
    return List<String>.from(slots);
  }

  static Future<void> saveBlockedTimeSlots(List<String> slots) async {
    await _userDataBox.put('blocked_time_slots', slots);
  }

  static Future<ThemeMode> getThemeMode() async {
    final mode = _userDataBox.get('theme_mode', defaultValue: 'system');
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static Future<void> saveThemeMode(ThemeMode mode) async {
    String modeString = 'system';
    switch (mode) {
      case ThemeMode.light:
        modeString = 'light';
        break;
      case ThemeMode.dark:
        modeString = 'dark';
        break;
      case ThemeMode.system:
        modeString = 'system';
        break;
    }
    await _userDataBox.put('theme_mode', modeString);
  }

  static Future<int> getTotalBreathingExercises() async {
    return _userDataBox.get('total_breathing_exercises', defaultValue: 0);
  }

  static Future<void> saveTotalBreathingExercises(int count) async {
    await _userDataBox.put('total_breathing_exercises', count);
  }

  // Anxiety Logs Methods
  static Future<List<AnxietyLog>> getAnxietyLogs() async {
    final logs = _logsBoxInstance.values.toList();
    return logs.map((e) => AnxietyLog.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> saveAnxietyLogs(List<AnxietyLog> logs) async {
    await _logsBoxInstance.clear();
    for (var log in logs) {
      await _logsBoxInstance.add(log.toJson());
    }
  }

  // Call Scripts Methods
  static Future<List<CallScript>> getCallScripts() async {
    final scripts = _scriptsBoxInstance.values.toList();
    return scripts
        .map((e) => CallScript.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> saveCallScripts(List<CallScript> scripts) async {
    await _scriptsBoxInstance.clear();
    for (var script in scripts) {
      await _scriptsBoxInstance.add(script.toJson());
    }
  }

  // Practice Sessions Methods
  static Future<List<PracticeSession>> getPracticeSessions() async {
    final sessions = _sessionsBoxInstance.values.toList();
    return sessions
        .map((e) => PracticeSession.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> savePracticeSessions(List<PracticeSession> sessions) async {
    await _sessionsBoxInstance.clear();
    for (var session in sessions) {
      await _sessionsBoxInstance.add(session.toJson());
    }
  }

  // Achievements Methods
  static Future<List<Achievement>> getAchievements() async {
    final achievements = _achievementsBoxInstance.values.toList();
    return achievements
        .map((e) => Achievement.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> saveAchievements(List<Achievement> achievements) async {
    await _achievementsBoxInstance.clear();
    for (var achievement in achievements) {
      await _achievementsBoxInstance.add(achievement.toJson());
    }
  }

  // Clear all data (for privacy/reset)
  static Future<void> clearAllData() async {
    await _userDataBox.clear();
    await _logsBoxInstance.clear();
    await _scriptsBoxInstance.clear();
    await _sessionsBoxInstance.clear();
    await _achievementsBoxInstance.clear();
  }
}
