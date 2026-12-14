import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Kopiert vom Elternteil gewählte Videodateien in den App-Speicher, damit sie
/// auch offline und dauerhaft verfügbar sind.
class LocalVideoStore {
  /// Lässt Eltern eine Videodatei wählen und kopiert sie. Gibt Titelvorschlag
  /// und Pfad zurück, oder null bei Abbruch.
  static Future<({String title, String path})?> pickAndImport() async {
    final picked = await FilePicker.pickFile(type: FileType.video);
    if (picked == null) return null;
    final dir = Directory(p.join((await getApplicationDocumentsDirectory()).path, 'videos'));
    await dir.create(recursive: true);
    final name = '${DateTime.now().millisecondsSinceEpoch}_${p.basename(picked.name)}';
    final dest = p.join(dir.path, name);
    await picked.xFile.saveTo(dest);
    return (title: p.basenameWithoutExtension(picked.name), path: dest);
  }

  static Future<void> delete(String path) async {
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }
}
