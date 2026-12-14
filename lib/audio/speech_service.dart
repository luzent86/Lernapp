import 'package:flutter_tts/flutter_tts.dart';

import '../content/task.dart';

/// Gesprochene Texte. Bis die fertigen Audiodateien (Sprachsynthese) im
/// Projekt liegen, nutzt Lerni dafür die Sprachausgabe des Geräts.
abstract class SpeechService {
  /// Spricht die Zeilen nacheinander. Kehrt zurück, wenn fertig oder gestoppt.
  Future<void> speak(List<SpeechLine> lines);
  Future<void> stop();
  double get volume;
  set volume(double v);
  bool get enabled;
  set enabled(bool v);
}

class DeviceSpeech implements SpeechService {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;
  int _generation = 0;

  @override
  double volume = 1.0;

  @override
  bool enabled = true;

  Future<void> _init() async {
    if (_ready) return;
    _ready = true;
    try {
      await _tts.awaitSpeakCompletion(true);
      await _tts.setSpeechRate(0.42);
      await _tts.setPitch(1.25);
    } catch (_) {}
  }

  @override
  Future<void> speak(List<SpeechLine> lines) async {
    if (!enabled) return;
    final gen = ++_generation;
    try {
      await _init();
      await _tts.stop();
      await _tts.setVolume(volume);
      for (final l in lines) {
        if (gen != _generation) return;
        await _tts.setLanguage(l.lang == 'en' ? 'en-US' : 'de-DE');
        await _tts.speak(l.text);
      }
    } catch (_) {
      // Fehlende Sprachausgabe darf die App nicht stören.
    }
  }

  @override
  Future<void> stop() async {
    _generation++;
    try {
      await _tts.stop();
    } catch (_) {}
  }
}

/// Stumme Variante für Tests.
class SilentSpeech implements SpeechService {
  final List<List<SpeechLine>> spoken = [];

  @override
  double volume = 1.0;

  @override
  bool enabled = true;

  @override
  Future<void> speak(List<SpeechLine> lines) async => spoken.add(lines);

  @override
  Future<void> stop() async {}
}
