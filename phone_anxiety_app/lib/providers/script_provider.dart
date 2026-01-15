import 'package:flutter/material.dart';
import '../models/call_script.dart';
import '../services/storage_service.dart';

class ScriptProvider extends ChangeNotifier {
  List<CallScript> _scripts = [];

  ScriptProvider() {
    _loadScripts();
  }

  List<CallScript> get scripts => _scripts;

  List<CallScript> get customScripts =>
      _scripts.where((s) => s.isCustom).toList();

  List<CallScript> get prebuiltScripts =>
      _scripts.where((s) => !s.isCustom).toList();

  Future<void> _loadScripts() async {
    _scripts = await StorageService.getCallScripts();

    // Add default scripts if none exist
    if (_scripts.isEmpty) {
      _scripts = _getDefaultScripts();
      await StorageService.saveCallScripts(_scripts);
    }

    notifyListeners();
  }

  Future<void> addScript(CallScript script) async {
    _scripts.add(script);
    await StorageService.saveCallScripts(_scripts);
    notifyListeners();
  }

  Future<void> updateScript(CallScript script) async {
    final index = _scripts.indexWhere((s) => s.id == script.id);
    if (index != -1) {
      _scripts[index] = script;
      await StorageService.saveCallScripts(_scripts);
      notifyListeners();
    }
  }

  Future<void> deleteScript(String scriptId) async {
    _scripts.removeWhere((s) => s.id == scriptId);
    await StorageService.saveCallScripts(_scripts);
    notifyListeners();
  }

  Future<void> incrementScriptUsage(String scriptId) async {
    final index = _scripts.indexWhere((s) => s.id == scriptId);
    if (index != -1) {
      _scripts[index] = _scripts[index].copyWith(
        timesUsed: _scripts[index].timesUsed + 1,
      );
      await StorageService.saveCallScripts(_scripts);
      notifyListeners();
    }
  }

  List<CallScript> getScriptsByCategory(String category) {
    return _scripts.where((s) => s.category == category).toList();
  }

  List<String> getCategories() {
    return _scripts.map((s) => s.category).toSet().toList();
  }

  List<CallScript> _getDefaultScripts() {
    return [
      CallScript(
        id: '1',
        title: 'Restaurant Order',
        category: 'Food & Dining',
        scriptLines: [
          'Hi, I\'d like to place an order for pickup/delivery.',
          'I\'d like to order [your order items].',
          'What\'s the estimated time for pickup/delivery?',
          'Can I pay with card when I arrive/card over phone?',
          'Thank you! See you soon.',
        ],
        createdAt: DateTime.now(),
        description: 'Template for ordering food from a restaurant',
      ),
      CallScript(
        id: '2',
        title: 'Doctor Appointment',
        category: 'Medical',
        scriptLines: [
          'Hi, I\'d like to schedule an appointment with Dr. [Name].',
          'I\'m a [new/existing] patient.',
          'I\'m available on [days/times that work for you].',
          'Do I need to bring anything specific?',
          'Thank you for your help!',
        ],
        createdAt: DateTime.now(),
        description: 'Template for scheduling medical appointments',
      ),
      CallScript(
        id: '3',
        title: 'Customer Service Issue',
        category: 'Customer Service',
        scriptLines: [
          'Hello, I\'m calling about [issue/order number].',
          'The problem I\'m experiencing is [describe issue].',
          'I\'ve already tried [steps you\'ve taken].',
          'What are my options to resolve this?',
          'Thank you for your assistance.',
        ],
        createdAt: DateTime.now(),
        description: 'Template for customer service calls',
      ),
      CallScript(
        id: '4',
        title: 'Salon/Service Appointment',
        category: 'Personal Care',
        scriptLines: [
          'Hi, I\'d like to book an appointment for [service].',
          'Do you have any availability on [preferred date]?',
          'What time slots are available?',
          'Perfect, I\'ll take that appointment.',
          'See you then, thank you!',
        ],
        createdAt: DateTime.now(),
        description: 'Template for booking salon or service appointments',
      ),
      CallScript(
        id: '5',
        title: 'Work-Related Call',
        category: 'Professional',
        scriptLines: [
          'Hi [Name], this is [Your Name] calling about [topic].',
          'I wanted to discuss [main point].',
          'Do you have a few minutes to talk about this?',
          'Great, let me share the details...',
          'Thank you for your time. I\'ll follow up via email.',
        ],
        createdAt: DateTime.now(),
        description: 'Template for professional work calls',
      ),
      CallScript(
        id: '6',
        title: 'Making a Reservation',
        category: 'Reservations',
        scriptLines: [
          'Hello, I\'d like to make a reservation.',
          'For [number] people on [date] at [time].',
          'Do you have any tables available?',
          'Yes, that works. The name is [Your Name].',
          'Thank you, looking forward to it!',
        ],
        createdAt: DateTime.now(),
        description: 'Template for making reservations',
      ),
    ];
  }
}
