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
}

/// Dateiname der Aufnahme zu einem Satz. Muss mit tool/generate_audio.py
/// übereinstimmen.
String audioKey(SpeechLine l) =>
    sha1.convert(utf8.encode('${l.lang}|${l.text}')).toString().substring(0, 16);

const successJingleAsset = 'assets/audio/success.mp3';

String audioAsset(SpeechLine l) => 'assets/audio/${audioKey(l)}.mp3';

/// Spielt vorab erzeugte Aufnahmen ab, mit Gerätestimme als Ersatz.
class RecordedSpeech implements SpeechService {
  RecordedSpeech({SpeechService? fallback}) : _fallback = fallback ?? DeviceSpeech();

  final SpeechService _fallback;
  AudioPlayer _player = AudioPlayer();
  final Map<String, bool> _exists = {};
  int _generation = 0;
  double _volume = 1.0;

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

  @override
  Future<void> speak(List<SpeechLine> lines) async {
    if (!enabled) return;
    final gen = ++_generation;
    try {
      await _player.stop();
      await _fallback.stop();
      for (final l in lines) {
        if (gen != _generation) return;
        if (await _has(l)) {
          await _playAsset(audioAsset(l), const Duration(seconds: 15), gen);
        } else {
          await _fallback.speak([l]);
        }
      }
    } catch (_) {
      // Fehlende Sprachausgabe darf die App nicht stören.
    }
  }

  @override
  Future<void> playEffect(String asset) async {
    if (!enabled) return;
    try {
      await _player.stop();
      await _playAsset(asset, const Duration(seconds: 10), _generation);
    } catch (_) {}
  }

  /// Spielt eine Datei mit einem frischen Player, damit ein hängender
  /// Vorgänger (z. B. bei einer kurzen Datei) nichts blockiert.
  Future<void> _playAsset(String asset, Duration maxWait, int gen) async {
    final p = AudioPlayer();
    _player = p;
    try {
      await p.setReleaseMode(ReleaseMode.stop);
      await p.setVolume(_volume);
      final done = p.onPlayerStateChanged.firstWhere(
          (st) => st == PlayerState.completed || st == PlayerState.stopped);
      await p.play(AssetSource(asset.substring('assets/'.length)));
      await done.timeout(maxWait, onTimeout: () => PlayerState.stopped);
    } finally {
      if (identical(_player, p)) _player = AudioPlayer();
      unawaited(p.dispose());
    }
  }

  @override
  Future<void> stop() async {
    _generation++;
    try {
      await _player.stop();
    } catch (_) {}
    await _fallback.stop();
  }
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
