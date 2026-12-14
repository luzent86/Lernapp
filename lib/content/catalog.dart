import 'dart:math';

import 'task.dart';
import 'worlds.dart';

/// Alle Aufgaben aller Lernwelten, einmal erzeugt.
class TaskCatalog {
  TaskCatalog._(this._byWorld);

  factory TaskCatalog.build() => TaskCatalog._({
        'zahlen': zahlenTasks(),
        'deutsch': deutschTasks(),
        'englisch': englischTasks(),
        'formen': formenTasks(),
        'denken': denkenTasks(),
        'gedaechtnis': gedaechtnisTasks(),
      });

  final Map<String, List<ChoiceTask>> _byWorld;

  List<ChoiceTask> tasksFor(String worldId) => _byWorld[worldId]!;

  Iterable<ChoiceTask> get all => _byWorld.values.expand((t) => t);

  ChoiceTask byId(String id) => all.firstWhere((t) => t.id == id);
}

/// Stellt eine Runde mit genau [count] Aufgaben zusammen.
class RoundBuilder {
  RoundBuilder(this.catalog, {Random? random, this.count = 6})
      : _rng = random ?? Random();

  final TaskCatalog catalog;
  final Random _rng;
  final int count;

  /// Wählt Aufgaben nahe der aktuellen Stufe je Fähigkeit, möglichst
  /// gemischt und ohne die zuletzt gespielten ([recentIds]).
  List<ChoiceTask> build(
    String worldId, {
    required int Function(String skillId) levelFor,
    Set<String> recentIds = const {},
  }) {
    final all = catalog.tasksFor(worldId);
    final chosen = <ChoiceTask>[];
    while (chosen.length < count) {
      final scored = <(ChoiceTask, double)>[];
      for (final t in all) {
        if (chosen.any((c) => c.id == t.id)) continue;
        var cost = (t.meta.difficulty - levelFor(t.meta.skillId)).abs() * 2.0;
        if (recentIds.contains(t.id)) cost += 6;
        cost += chosen.where((c) => c.meta.taskType == t.meta.taskType).length * 1.5;
        cost += chosen.where((c) => c.meta.skillId == t.meta.skillId).length * 0.5;
        scored.add((t, cost + _rng.nextDouble()));
      }
      scored.sort((a, b) => a.$2.compareTo(b.$2));
      chosen.add(scored.first.$1);
    }
    return [for (final t in chosen) t.shuffled(_rng)];
  }

  /// Ähnliche Übungsaufgabe: gleiche Fähigkeit, andere Aufgabe, eher leichter.
  ChoiceTask practiceFor(ChoiceTask task, {Set<String> usedIds = const {}}) {
    final candidates = catalog
        .tasksFor(task.meta.worldId)
        .where((t) =>
            t.meta.skillId == task.meta.skillId &&
            t.id != task.id &&
            !usedIds.contains(t.id))
        .toList();
    final pool = candidates.isNotEmpty
        ? candidates
        : catalog
            .tasksFor(task.meta.worldId)
            .where((t) => t.id != task.id)
            .toList();
    pool.sort((a, b) {
      int cost(ChoiceTask t) => (t.meta.difficulty > task.meta.difficulty
              ? 3 * (t.meta.difficulty - task.meta.difficulty)
              : task.meta.difficulty - t.meta.difficulty) +
          (t.meta.taskType == task.meta.taskType ? 0 : 2);
      return cost(a).compareTo(cost(b));
    });
    final best = pool.take(3).toList();
    return best[_rng.nextInt(best.length)].shuffled(_rng);
  }
}
