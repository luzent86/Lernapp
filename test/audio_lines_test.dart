import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/audio/speech_service.dart';
import 'package:lerni/audio/ui_lines.dart';
import 'package:lerni/content/catalog.dart';
import 'package:lerni/content/task.dart';

/// Sammelt alle gesprochenen Sätze in tool/audio_lines.json.
/// Neu schreiben: UPDATE_AUDIO_LINES=1 flutter test test/audio_lines_test.dart
void main() {
  test('tool/audio_lines.json passt zu den Sätzen der App', () {
    final lines = <String, SpeechLine>{};
    void add(SpeechLine l) => lines[audioKey(l)] = l;
    for (final t in TaskCatalog.build().all) {
      t.allSpeech.forEach(add);
    }
    allUiLines.map(SpeechLine.new).forEach(add);
    final list = lines.entries
        .map((e) => {'key': e.key, 'lang': e.value.lang, 'text': e.value.text})
        .toList()
      ..sort((a, b) => a['key']!.compareTo(b['key']!));
    final json = '${const JsonEncoder.withIndent('  ').convert(list)}\n';
    final file = File('tool/audio_lines.json');
    if (Platform.environment['UPDATE_AUDIO_LINES'] == '1') {
      file.writeAsStringSync(json);
    }
    expect(file.readAsStringSync(), json,
        reason: 'Sätze geändert: UPDATE_AUDIO_LINES=1 flutter test test/audio_lines_test.dart');
  });
}
