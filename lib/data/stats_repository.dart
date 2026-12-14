import 'package:drift/drift.dart';

import 'database.dart';

/// Kennzahlen für einen Zeitraum.
class PeriodStats {
  const PeriodStats({
    required this.tasks,
    required this.solvedWithoutHelp,
    required this.solvedWithHelp,
    required this.failed,
    required this.wrongAttempts,
    required this.hints,
    required this.roundsSucceeded,
    required this.roundsAborted,
    required this.roundsOther,
    required this.learningMinutes,
  });

  final int tasks;
  final int solvedWithoutHelp;
  final int solvedWithHelp;
  final int failed;
  final int wrongAttempts;
  final int hints;
  final int roundsSucceeded;
  final int roundsAborted;
  final int roundsOther;
  final int learningMinutes;

  int get rounds => roundsSucceeded + roundsAborted + roundsOther;

  /// Anteil der Aufgaben, die ohne Hilfe gelöst wurden (0 bis 1).
  double get successRate => tasks == 0 ? 0 : solvedWithoutHelp / tasks;
}

enum SkillState { mastered, developing, needsPractice }

class SkillSummary {
  const SkillSummary(this.skillId, this.state, this.level, this.results);
  final String skillId;
  final SkillState state;
  final int level;
  final int results;
}

class GroupStats {
  const GroupStats(this.key, this.tasks, this.solvedWithoutHelp, this.failed);
  final String key;
  final int tasks;
  final int solvedWithoutHelp;
  final int failed;
  double get rate => tasks == 0 ? 0 : solvedWithoutHelp / tasks;
}

/// Auswertungen für den Elternbereich. Liest nur Lernhistorie, nie Belohnungen.
class StatsRepository {
  StatsRepository(this.db);

  final AppDatabase db;

  Future<PeriodStats> period(DateTime from, DateTime to) async {
    final results = await (db.select(db.taskResults)
          ..where((t) => t.finishedAt.isBetweenValues(from, to)))
        .get();
    final rounds = await (db.select(db.rounds)
          ..where((r) => r.endedAt.isBetweenValues(from, to)))
        .get();
    final attempts = await (db.select(db.attemptEvents)
          ..where((a) => a.at.isBetweenValues(from, to)))
        .get();
    var minutes = 0.0;
    for (final r in rounds) {
      minutes += r.endedAt!.difference(r.startedAt).inSeconds / 60;
    }
    return PeriodStats(
      tasks: results.length,
      solvedWithoutHelp:
          results.where((r) => r.outcome == 'solved' && r.wrongAnswers == 0).length,
      solvedWithHelp: results
          .where((r) =>
              r.outcome == 'solvedAfterHelp' ||
              (r.outcome == 'solved' && r.wrongAnswers > 0))
          .length,
      failed: results.where((r) => r.outcome == 'failed').length,
      wrongAttempts: attempts.where((a) => !a.correct).length,
      hints: results.fold(0, (sum, r) => sum + r.hintsUsed),
      roundsSucceeded: rounds.where((r) => r.status == 'succeeded').length,
      roundsAborted: rounds.where((r) => r.status == 'aborted').length,
      roundsOther:
          rounds.where((r) => r.status == 'completedWithFailures').length,
      learningMinutes: minutes.round(),
    );
  }

  Future<PeriodStats> day(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    return period(start, start.add(const Duration(days: 1)));
  }

  /// Aufgaben pro Tag für die letzten [days] Tage (älteste zuerst).
  Future<List<({DateTime day, int tasks, int solvedWithoutHelp})>> dailySeries(
      int days,
      {DateTime? today}) async {
    final end = today ?? DateTime.now();
    final startDay = DateTime(end.year, end.month, end.day)
        .subtract(Duration(days: days - 1));
    final results = await (db.select(db.taskResults)
          ..where((t) => t.finishedAt.isBiggerOrEqualValue(startDay)))
        .get();
    return [
      for (var i = 0; i < days; i++)
        () {
          final d = DateTime(startDay.year, startDay.month, startDay.day + i);
          final inDay = results.where((r) =>
              r.finishedAt.year == d.year &&
              r.finishedAt.month == d.month &&
              r.finishedAt.day == d.day);
          return (
            day: d,
            tasks: inDay.length,
            solvedWithoutHelp: inDay
                .where((r) => r.outcome == 'solved' && r.wrongAnswers == 0)
                .length,
          );
        }(),
    ];
  }

  Future<List<GroupStats>> byWorld() => _group((r) => r.worldId);

  Future<List<GroupStats>> byTaskType() => _group((r) => r.taskType);

  Future<List<GroupStats>> _group(String Function(TaskResult) key) async {
    final results = await db.select(db.taskResults).get();
    final map = <String, List<TaskResult>>{};
    for (final r in results) {
      map.putIfAbsent(key(r), () => []).add(r);
    }
    return [
      for (final e in map.entries)
        GroupStats(
          e.key,
          e.value.length,
          e.value.where((r) => r.outcome == 'solved' && r.wrongAnswers == 0).length,
          e.value.where((r) => r.outcome == 'failed').length,
        ),
    ]..sort((a, b) => b.tasks.compareTo(a.tasks));
  }

  /// Fähigkeiten nach den jeweils letzten [window] Ergebnissen eingeordnet:
  /// sicher (mind. 5 Ergebnisse, mind. 80 % ohne Hilfe), Übungsbedarf
  /// (mind. 3 Ergebnisse, höchstens 40 % ohne Hilfe), sonst in Entwicklung.
  Future<List<SkillSummary>> skills(int profileId, {int window = 10}) async {
    final results = await (db.select(db.taskResults)
          ..orderBy([(t) => OrderingTerm.desc(t.finishedAt), (t) => OrderingTerm.desc(t.id)]))
        .get();
    final levels = {
      for (final l in await (db.select(db.skillLevels)
            ..where((t) => t.profileId.equals(profileId)))
          .get())
        l.skillId: l.level
    };
    final bySkill = <String, List<TaskResult>>{};
    for (final r in results) {
      final list = bySkill.putIfAbsent(r.skillId, () => []);
      if (list.length < window) list.add(r);
    }
    return [
      for (final e in bySkill.entries)
        () {
          final clean = e.value
              .where((r) => r.outcome == 'solved' && r.wrongAnswers == 0)
              .length;
          final n = e.value.length;
          final rate = clean / n;
          final state = n >= 5 && rate >= 0.8
              ? SkillState.mastered
              : (n >= 3 && rate <= 0.4
                  ? SkillState.needsPractice
                  : SkillState.developing);
          return SkillSummary(e.key, state, levels[e.key] ?? 1, n);
        }(),
    ];
  }

  Future<List<Round>> recentRounds({int limit = 15}) => (db.select(db.rounds)
        ..where((r) => r.endedAt.isNotNull())
        ..orderBy([(r) => OrderingTerm.desc(r.startedAt)])
        ..limit(limit))
      .get();
}
