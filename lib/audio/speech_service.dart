import 'dart:async';
import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../content/task.dart';

/// Gesprochene Texte. Lerni spielt vorab erzeugte Audiodateien ab
/// ([RecordedSpeech]); fehlt eine Datei, springt die Sprachausgabe des Geräts ein.
abstract class SpeechService {
  /// Spricht die Zeilen nacheinander. Kehrt zurück, wenn fertig oder gestoppt.
  Future<void> speak(List<SpeechLine> lines);
  Future<void> stop();

  /// Spielt einen kurzen Klang (z. B. Erfolgsmusik) und kehrt danach zurück.
  Future<void> playEffect(String asset);
  double get volume;
  set volume(double v);
  bool get enabled;
  set enabled(bool v);

  /// Letzter Abspielfehler, null wenn alles geklappt hat.
  String? get lastError;
}

/// Dateiname der Aufnahme zu einem Satz. Muss mit tool/generate_audio.py
/// übereinstimmen.
String audioKey(SpeechLine l) =>
    sha1.convert(utf8.encode('${l.lang}|${l.text}')).toString().substring(0, 16);

const successJingleAsset = 'assets/audio/success.mp3';

String audioAsset(SpeechLine l) => 'assets/audio/${audioKey(l)}.mp3';

/// Spielt vorab erzeugte Aufnahmen ab, mit Gerätestimme als Ersatz.
/// Jeder Schritt ist einzeln abgesichert: Scheitert die Aufnahme, spricht
/// die Gerätestimme, und der Fehler steht in [lastError].
class RecordedSpeech implements SpeechService {
  RecordedSpeech({SpeechService? fallback}) : _fallback = fallback ?? DeviceSpeech();

  final SpeechService _fallback;
  AudioPlayer _player = AudioPlayer();
  final Map<String, bool> _exists = {};
  int _generation = 0;
  double _volume = 1.0;

  /// Letzter Fehler beim Abspielen (für die Probe im Elternbereich).
  @override
  String? lastError;

  @override
  double get volume => _volume;
  @override
  set volume(double v) {
    _volume = v;
    _fallback.volume = v;
  }

  @override
  bool get enabled => _fallback.enabled;
  @override
  set enabled(bool v) => _fallback.enabled = v;

  Future<bool> _has(SpeechLine l) async {
    final asset = audioAsset(l);
    // Leere oder abgeschnittene Dateien zählen als fehlend (dann spricht das Gerät).
    return _exists[asset] ??= await rootBundle
        .load(asset)
        .then((d) => d.lengthInBytes > 500, onError: (_) => false);
  }

  Future<void> _stopPlayer() async {
    try {
      await _player.stop();
    } catch (_) {}
  }

  /// Spielt eine Datei bis zum Ende. Gibt false zurück, wenn das scheitert.
  Future<bool> _tryPlay(String asset, Duration maxWait) async {
    try {
      await _player.setVolume(_volume);
      final done = _player.onPlayerComplete.first;
      await _player.play(AssetSource(asset.substring('assets/'.length)));
      await done.timeout(maxWait, onTimeout: () {});
      return true;
    } catch (e) {
      lastError = '$asset: $e';
      // Neuen Player anlegen, falls der alte in einem schlechten Zustand ist.
      try {
        unawaited(_player.dispose());
      } catch (_) {}
      _player = AudioPlayer();
      return false;
    }
  }

  @override
  Future<void> speak(List<SpeechLine> lines) async {
    if (!enabled) return;
    final gen = ++_generation;
    lastError = null;
    await _stopPlayer();
    await _fallback.stop();
    for (final l in lines) {
      if (gen != _generation) return;
      var played = false;
      try {
        if (await _has(l)) {
          played = await _tryPlay(audioAsset(l), const Duration(seconds: 15));
        }
      } catch (e) {
        lastError = '$e';
      }
      if (gen != _generation) return;
      if (!played) {
        try {
          await _fallback.speak([l]);
        } catch (_) {}
      }
    }
  }

  @override
  Future<void> playEffect(String asset) async {
    if (!enabled) return;
    final gen = ++_generation;
    lastError = null;
    await _stopPlayer();
    await _fallback.stop();
    if (gen != _generation) return;
    await _tryPlay(asset, const Duration(seconds: 10));
  }

  @override
  Future<void> stop() async {
    _generation++;
    await _stopPlayer();
    try {
      await _fallback.stop();
    } catch (_) {}
  }
}

class DeviceSpeech implements SpeechService {
  @override
  String? lastError;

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
  Future<void> playEffect(String asset) async {}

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
  @override
  String? lastError;

  final List<List<SpeechLine>> spoken = [];

  @override
  double volume = 1.0;

  @override
  bool enabled = true;

  @override
  Future<void> speak(List<SpeechLine> lines) async => spoken.add(lines);

  @override
  Future<void> playEffect(String asset) async {}

  @override
  Future<void> stop() async {}
}
