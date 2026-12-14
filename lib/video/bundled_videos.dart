import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../data/learning_repository.dart';

/// Frei lizenzierte Beispielvideos, die mit der App ausgeliefert werden.
///
/// Die Liste steht in `assets/videos/manifest.json`. Beim ersten Start werden
/// die Dateien in den App-Speicher kopiert und als normale lokale Videos
/// eingetragen. Eltern können sie danach wie jedes andere Video ausschalten
/// oder löschen, sie kommen nicht zurück.
class BundledVideos {
  static const _doneKey = 'bundled_videos_v1';
  static const _manifest = 'assets/videos/manifest.json';

  /// Trägt die Beispielvideos einmalig ein. Fehler brechen den App-Start nie ab.
  static Future<void> installOnce(LearningRepository repo) async {
    try {
      if (await repo.setting(_doneKey) != null) return;
      final entries = parseManifest(await rootBundle.loadString(_manifest));
      final dir = Directory(p.join((await getApplicationDocumentsDirectory()).path, 'videos'));
      await dir.create(recursive: true);
      for (final e in entries) {
        final data = await rootBundle.load('assets/videos/${e.file}');
        final dest = File(p.join(dir.path, 'beispiel_${e.file}'));
        await dest.writeAsBytes(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          flush: true,
        );
        await repo.addVideo(title: e.title, source: 'local', reference: dest.path);
      }
      await repo.putSetting(_doneKey, '1');
    } catch (_) {
      // Beim nächsten Start erneut versuchen.
    }
  }

  static List<BundledVideo> parseManifest(String json) {
    final list = jsonDecode(json) as List<dynamic>;
    return [
      for (final e in list.cast<Map<String, dynamic>>())
        BundledVideo(
          file: e['file'] as String,
          title: e['title'] as String,
          license: e['license'] as String? ?? '',
        ),
    ];
  }
}

class BundledVideo {
  const BundledVideo({required this.file, required this.title, required this.license});
  final String file;
  final String title;
  final String license;
}
