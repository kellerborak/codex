import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

class AccessibilityProvider extends ChangeNotifier {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  bool _isListening = false;
  bool _speechEnabled = false;
  String _lastWords = '';
  double _textSize = 1.0; // Scale factor for text
  bool _highContrastMode = false;

  AccessibilityProvider() {
    _initSpeech();
    _initTts();
  }

  // Getters
  bool get isListening => _isListening;
  bool get speechEnabled => _speechEnabled;
  String get lastWords => _lastWords;
  double get textSize => _textSize;
  bool get highContrastMode => _highContrastMode;

  Future<void> _initSpeech() async {
    _speechEnabled = await _speech.initialize();
    notifyListeners();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
  }

  Future<void> startListening(Function(String) onResult) async {
    if (!_speechEnabled) return;

    _lastWords = '';
    _isListening = true;
    notifyListeners();

    await _speech.listen(
      onResult: (result) {
        _lastWords = result.recognizedWords;
        onResult(_lastWords);
        notifyListeners();
      },
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 3),
      cancelOnError: true,
      partialResults: true,
    );
  }

  Future<void> stopListening() async {
    _isListening = false;
    await _speech.stop();
    notifyListeners();
  }

  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _tts.stop();
  }

  void setTextSize(double size) {
    _textSize = size;
    notifyListeners();
  }

  void toggleHighContrast() {
    _highContrastMode = !_highContrastMode;
    notifyListeners();
  }

  // Voice command processing
  String? processVoiceCommand(String command) {
    final lowerCommand = command.toLowerCase();

    if (lowerCommand.contains('start breathing') ||
        lowerCommand.contains('breathing exercise')) {
      return 'navigate_breathing';
    } else if (lowerCommand.contains('practice call') ||
        lowerCommand.contains('simulate call')) {
      return 'navigate_practice';
    } else if (lowerCommand.contains('view scripts') ||
        lowerCommand.contains('show scripts')) {
      return 'navigate_scripts';
    } else if (lowerCommand.contains('log anxiety') ||
        lowerCommand.contains('record anxiety')) {
      return 'log_anxiety';
    } else if (lowerCommand.contains('go home') ||
        lowerCommand.contains('home screen')) {
      return 'navigate_home';
    } else if (lowerCommand.contains('dark mode') ||
        lowerCommand.contains('toggle theme')) {
      return 'toggle_theme';
    }

    return null;
  }

  @override
  void dispose() {
    _speech.stop();
    _tts.stop();
    super.dispose();
  }
}
