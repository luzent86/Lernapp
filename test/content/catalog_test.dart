import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/content/catalog.dart';
import 'package:lerni/content/task.dart';
import 'package:lerni/content/worlds.dart';

/// Signatur ohne rein kosmetische Unterschiede (z. B. anderes Zähl-Symbol).
String signature(ChoiceTask t) {
  String norm(Visual? v) => switch (v) {
        null => '-',
        GroupVisual(:final count) => 'group$count',
        _ => v.key,
      };
  return '${t.meta.taskType}|${norm(t.stimulus)}|${norm(t.options[t.correct])}'
      '|${t.memorize?.map(norm).join(',')}|${t.intro.map((i) => i.text).join()}';
}

void main() {
  final catalog = TaskCatalog.build();

  test('eindeutige Aufgaben-IDs', () {
    final ids = catalog.all.map((t) => t.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  for (final w in worlds) {
    test('${w.name}: mindestens 50 echte, verschiedene Aufgaben', () {
      final tasks = catalog.tasksFor(w.id);
      final distinct = tasks
          .where((t) => !t.id.contains(RegExp(r'-[123]$')) || t.meta.taskType != 'zaehlen')
          .map(signature)
          .toSet();
      expect(distinct.length, greaterThanOrEqualTo(50));
    });

    test('${w.name}: jede Aufgabe ist gültig', () {
      for (final t in catalog.tasksFor(w.id)) {
        expect(t.options.length, inInclusiveRange(2, 4), reason: t.id);
        expect(t.correct, inInclusiveRange(0, t.options.length - 1), reason: t.id);
        final keys = t.options.map((o) => o.key).toSet();
        expect(keys.length, t.options.length, reason: 'doppelte Antwort in ${t.id}');
        expect(t.meta.difficulty, inInclusiveRange(1, 5), reason: t.id);
        expect(t.intro, isNotEmpty);
        expect(t.hint, isNotEmpty);
        expect(t.explanation.first.text, isNotEmpty);
      }
    });
  }

  test('Mischen bewahrt die richtige Antwort', () {
    final rng = Random(1);
    for (final t in catalog.all) {
      final s = t.shuffled(rng);
      expect(s.options[s.correct].key, t.options[t.correct].key, reason: t.id);
    }
  });

  group('RoundBuilder', () {
    for (final w in worlds) {
      test('${w.name}: genau sechs verschiedene Aufgaben', () {
        final b = RoundBuilder(catalog, random: Random(7));
        final round = b.build(w.id, levelFor: (_) => 2);
        expect(round.length, 6);
        expect(round.map((t) => t.id).toSet().length, 6);
        expect(round.every((t) => t.meta.worldId == w.id), isTrue);
      });
    }

    test('hält sich nahe an die Stufe', () {
      final b = RoundBuilder(catalog, random: Random(3));
      final round = b.build('zahlen', levelFor: (_) => 1);
      final avg = round.map((t) => t.meta.difficulty).reduce((a, b) => a + b) / 6;
      expect(avg, lessThan(2.5));
    });

    test('vermeidet kürzlich gespielte Aufgaben', () {
      final b = RoundBuilder(catalog, random: Random(5));
      final first = b.build('deutsch', levelFor: (_) => 2);
      final second = b.build('deutsch',
          levelFor: (_) => 2, recentIds: first.map((t) => t.id).toSet());
      expect(second.map((t) => t.id).toSet().intersection(first.map((t) => t.id).toSet()),
          isEmpty);
    });

    test('Übungsaufgabe ist eine andere Aufgabe derselben Fähigkeit', () {
      final b = RoundBuilder(catalog, random: Random(9));
      for (final t in catalog.all.take(200)) {
        final p = b.practiceFor(t);
        expect(p.id, isNot(t.id));
        expect(p.meta.worldId, t.meta.worldId);
      }
    });
  });
}
