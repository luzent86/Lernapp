import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

import '../audio/speech_service.dart';
import '../content/catalog.dart';
import '../content/worlds.dart';
import '../data/database.dart';
import '../data/learning_repository.dart';
import '../video/bundled_videos.dart';

/// Gemeinsame Dienste der App.
class AppServices {
  AppServices({
    required this.repo,
    required this.catalog,
    required this.speech,
    required this.profile,
  });

  final LearningRepository repo;
  final TaskCatalog catalog;
  final SpeechService speech;
  ChildProfile profile;

  static Future<AppServices> create(AppDatabase db, SpeechService speech) async {
    final repo = LearningRepository(db);
    final profile = await repo.ensureProfile();
    final s = AppServices(
        repo: repo, catalog: TaskCatalog.build(), speech: speech, profile: profile);
    await s.loadAudioSettings();
    await BundledVideos.installOnce(repo);
    return s;
  }

  // --- Elternbereich: PIN ---

  Future<bool> hasPin() async => (await repo.setting('pin_hash')) != null;

  Future<void> setPin(String pin) async {
    final salt = List.generate(8, (_) => Random.secure().nextInt(36).toRadixString(36)).join();
    await repo.putSetting('pin_salt', salt);
    await repo.putSetting('pin_hash', _hash(pin, salt));
  }

  Future<bool> checkPin(String pin) async {
    final hash = await repo.setting('pin_hash');
    final salt = await repo.setting('pin_salt');
    if (hash == null || salt == null) return false;
    return _hash(pin, salt) == hash;
  }

  String _hash(String pin, String salt) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();

  // --- Lernwelten ---

  Future<Set<String>> enabledWorlds() async {
    final v = await repo.setting('worlds');
    if (v == null) return {for (final w in worlds) w.id};
    return v.split(',').where((e) => e.isNotEmpty).toSet();
  }

  Future<void> setEnabledWorlds(Set<String> ids) =>
      repo.putSetting('worlds', ids.join(','));

  // --- Audio ---

  Future<void> loadAudioSettings() async {
    speech.volume = double.tryParse(await repo.setting('volume') ?? '') ?? 1.0;
    speech.enabled = (await repo.setting('speech') ?? '1') == '1';
  }

  Future<void> saveAudioSettings({double? volume, bool? speechOn}) async {
    if (volume != null) {
      speech.volume = volume;
      await repo.putSetting('volume', volume.toString());
    }
    if (speechOn != null) {
      speech.enabled = speechOn;
      await repo.putSetting('speech', speechOn ? '1' : '0');
    }
  }

  Future<void> setAge(int years) async {
    await repo.setAge(profile.id, years);
    profile = await repo.ensureProfile();
  }
}
