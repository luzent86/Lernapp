import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/data/database.dart';
import 'package:lerni/data/learning_repository.dart';
import 'package:lerni/data/stats_repository.dart';
import 'package:lerni/domain/round_session.dart';
import 'package:lerni/domain/task_meta.dart';

void main() {
  late AppDatabase db;
  late LearningRepository repo;
  late StatsRepository stats;
  late ChildProfile profile;
  final ids = List.generate(6, (i) => 't$i');
  final metas = {
    for (final id in ids)
      id: TaskMeta(
          taskId: id, worldId: 'zahlen', taskType: 'zaehlen', skillId: 'zaehlen', difficulty: 1),
  };
  final now = DateTime(2026, 12, 14, 10);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = LearningRepository(db);
    stats = StatsRepository(db);
    profile = await repo.ensureProfile(ageYears: 4);
  });
  tearDown(() => db.close());

  Future<void> play(RoundSession r, {DateTime? at}) => repo.saveFinishedRound(
        profile: profile,
        worldId: 'zahlen',
        round: r,
        metas: metas,
        startedAt: (at ?? now).subtract(const Duration(minutes: 4)),
        now: at ?? now,
      );

  RoundSession clean() {
    final r = RoundSession(taskIds: ids);
    for (var i = 0; i < 6; i++) {
      r.answer(correct: true);
    }
    return r;
  }

  test('Tagesübersicht zählt Aufgaben, Runden und Lernzeit', () async {
    await play(clean());
    final r = RoundSession(taskIds: ids);
    r.answer(correct: false); // Hinweis, danach richtig
    r.answer(correct: true);
    for (var i = 0; i < 5; i++) {
      r.answer(correct: true);
    }
    await play(r);
    final d = await stats.day(now);
    expect(d.tasks, 12);
    expect(d.solvedWithoutHelp, 11);
    expect(d.solvedWithHelp, 1);
    expect(d.roundsSucceeded, 2);
    expect(d.wrongAttempts, 1);
    expect(d.learningMinutes, 8);
    expect(d.successRate, closeTo(11 / 12, 0.001));
  });

  test('anderer Tag bleibt außen vor', () async {
    await play(clean());
    final other = await stats.day(now.add(const Duration(days: 1)));
    expect(other.tasks, 0);
  });

  test('Verlauf liefert einen Eintrag pro Tag', () async {
    await play(clean());
    final series = await stats.dailySeries(7, today: now);
    expect(series, hasLength(7));
    expect(series.last.tasks, 6);
    expect(series.first.tasks, 0);
  });

  test('Fähigkeit wird nach mehreren sicheren Ergebnissen als sicher eingestuft', () async {
    await play(clean());
    final skills = await stats.skills(profile.id);
    expect(skills.single.skillId, 'zaehlen');
    expect(skills.single.state, SkillState.mastered);
  });

  test('Übungsbedarf bei vielen nicht bewältigten Aufgaben', () async {
    final r = RoundSession(taskIds: ids);
    for (var i = 0; i < 3; i++) {
      r.skip();
    }
    await play(r);
    final skills = await stats.skills(profile.id);
    expect(skills.single.state, SkillState.needsPractice);
    expect((await stats.day(now)).roundsAborted, 1);
  });

  test('Gruppierung nach Lernwelt und Aufgabentyp', () async {
    await play(clean());
    expect((await stats.byWorld()).single.tasks, 6);
    expect((await stats.byTaskType()).single.key, 'zaehlen');
  });

  test('letzte Runden', () async {
    await play(clean());
    expect(await stats.recentRounds(), hasLength(1));
  });
}
