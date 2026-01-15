import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class UserDataProvider extends ChangeNotifier {
  String _userName = '';
  int _currentStreak = 0;
  int _longestStreak = 0;
  DateTime? _lastActivityDate;
  bool _enableNotifications = true;
  bool _enableVoiceCommands = false;
  bool _autoMuteEnabled = false;
  List<String> _blockedTimeSlots = [];

  UserDataProvider() {
    _loadUserData();
  }

  // Getters
  String get userName => _userName;
  int get currentStreak => _currentStreak;
  int get longestStreak => _longestStreak;
  DateTime? get lastActivityDate => _lastActivityDate;
  bool get enableNotifications => _enableNotifications;
  bool get enableVoiceCommands => _enableVoiceCommands;
  bool get autoMuteEnabled => _autoMuteEnabled;
  List<String> get blockedTimeSlots => _blockedTimeSlots;

  Future<void> _loadUserData() async {
    _userName = await StorageService.getUserName();
    _currentStreak = await StorageService.getCurrentStreak();
    _longestStreak = await StorageService.getLongestStreak();
    _lastActivityDate = await StorageService.getLastActivityDate();
    _enableNotifications = await StorageService.getNotificationsEnabled();
    _enableVoiceCommands = await StorageService.getVoiceCommandsEnabled();
    _autoMuteEnabled = await StorageService.getAutoMuteEnabled();
    _blockedTimeSlots = await StorageService.getBlockedTimeSlots();
    notifyListeners();
  }

  Future<void> setUserName(String name) async {
    _userName = name;
    await StorageService.saveUserName(name);
    notifyListeners();
  }

  Future<void> updateStreak() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (_lastActivityDate != null) {
      final lastDate = DateTime(
        _lastActivityDate!.year,
        _lastActivityDate!.month,
        _lastActivityDate!.day,
      );

      final difference = today.difference(lastDate).inDays;

      if (difference == 1) {
        // Consecutive day
        _currentStreak++;
      } else if (difference > 1) {
        // Streak broken
        _currentStreak = 1;
      }
      // If difference == 0, same day, no change
    } else {
      // First activity
      _currentStreak = 1;
    }

    if (_currentStreak > _longestStreak) {
      _longestStreak = _currentStreak;
      await StorageService.saveLongestStreak(_longestStreak);
    }

    _lastActivityDate = now;
    await StorageService.saveCurrentStreak(_currentStreak);
    await StorageService.saveLastActivityDate(now);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    _enableNotifications = enabled;
    await StorageService.saveNotificationsEnabled(enabled);
    notifyListeners();
  }

  Future<void> setVoiceCommandsEnabled(bool enabled) async {
    _enableVoiceCommands = enabled;
    await StorageService.saveVoiceCommandsEnabled(enabled);
    notifyListeners();
  }

  Future<void> setAutoMuteEnabled(bool enabled) async {
    _autoMuteEnabled = enabled;
    await StorageService.saveAutoMuteEnabled(enabled);
    notifyListeners();
  }

  Future<void> addBlockedTimeSlot(String timeSlot) async {
    if (!_blockedTimeSlots.contains(timeSlot)) {
      _blockedTimeSlots.add(timeSlot);
      await StorageService.saveBlockedTimeSlots(_blockedTimeSlots);
      notifyListeners();
    }
  }

  Future<void> removeBlockedTimeSlot(String timeSlot) async {
    _blockedTimeSlots.remove(timeSlot);
    await StorageService.saveBlockedTimeSlots(_blockedTimeSlots);
    notifyListeners();
  }
}
