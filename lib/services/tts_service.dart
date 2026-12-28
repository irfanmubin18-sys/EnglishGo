
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  // Shared instance
  static final TtsService _instance =
      TtsService._internal();

  factory TtsService() => _instance;

  TtsService._internal();

  final FlutterTts _flutterTts = FlutterTts();

  Future<void>? _initialization;

  double _speechRate = 0.5;
  double _volume = 1.0;

  final ValueNotifier<bool> isSpeaking =
      ValueNotifier<bool>(false);

  double get speechRate => _speechRate;
  double get volume => _volume;

  bool get isSlowMode => _speechRate == 0.35;

  Future<void> initialize() {
    return _initialization ??= _configure();
  }

  Future<void> _configure() async {
    await _flutterTts.setLanguage('en-GB');
    await _flutterTts.setSpeechRate(_speechRate);
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setVolume(_volume);

    // Audio starts
    _flutterTts.setStartHandler(() {
      isSpeaking.value = true;
    });

    // Audio finishes
    _flutterTts.setCompletionHandler(() {
      isSpeaking.value = false;
    });

    // Audio is cancelled
    _flutterTts.setCancelHandler(() {
      isSpeaking.value = false;
    });

    // Audio error
    _flutterTts.setErrorHandler((message) {
      isSpeaking.value = false;
      debugPrint('TTS Error: $message');
    });
  }

  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;

    await initialize();
    await stop();

    try {
      final result = await _flutterTts.speak(text);

      if (result == 0) {
        isSpeaking.value = false;
        throw Exception('Unable to play audio');
      }
    } catch (error) {
      isSpeaking.value = false;
      rethrow;
    }
  }

  Future<void> stop() async {
    await _flutterTts.stop();
    isSpeaking.value = false;
  }

  Future<void> setSpeed(double speed) async {
    await initialize();
    await stop();

    _speechRate = speed.clamp(0.1, 1.0).toDouble();

    await _flutterTts.setSpeechRate(_speechRate);
  }

  Future<void> setSlowMode(bool enabled) async {
    await setSpeed(enabled ? 0.35 : 0.5);
  }

  Future<void> setVolume(double volume) async {
    await initialize();

    _volume = volume.clamp(0.0, 1.0).toDouble();

    await _flutterTts.setVolume(_volume);
  }

  Future<void> resetSettings() async {
    await setSpeed(0.5);
    await setVolume(1.0);
  }
}
