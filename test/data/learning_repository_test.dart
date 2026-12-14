import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/data/database.dart';
import 'package:lerni/data/learning_repository.dart';
import 'package:lerni/domain/round_session.dart';
import 'package:lerni/domain/task_meta.dart';

void main() {
  late AppDatabase db;
  late LearningRepository repo;
  late ChildProfile profile;

  final ids = List.generate(6, (i) => 't$i');
  final metas = {
    for (final id in ids)
      id: TaskMeta(
        taskId: id,
        worldId: 'zahlen',
        taskType: 'zaehlen',
        skillId: 'zaehlen_bis_5',
        difficulty: 1,
      ),
  };

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = LearningRepository(db);
    profile = await repo.ensureProfile(ageYears: 3);
  });

  tearDown(() => db.close());

  RoundSession successfulRound() {
    final r = RoundSession(taskIds: ids);
    for (var i = 0; i < 6; i++) {
      r.answer(correct: true);
    }
    return r;
  }

  Future<bool> save(RoundSession r) => repo.saveFinishedRound(
        profile: profile,
        worldId: 'zahlen',
        round: r,
        metas: metas,
        startedAt: DateTime(2026, 12, 14, 8),
      );

  test('Profil wird nur einmal angelegt', () async {
    final again = await repo.ensureProfile();
    expect(again.id, profile.id);
  });

  test('erfolgreiche Runde wird gespeichert und zählt für die Belohnung',
      () async {
    await save(successfulRound());
    final rounds = await db.select(db.rounds).get();
    expect(rounds.single.status, 'succeeded');
    expect(await db.select(db.taskResults).get(), hasLength(6));
    expect((await repo.rewardTracker(profile.id)).progress, 1);
  });

  test('nach fünf Runden wird ein Video freigeschaltet', () async {
    var unlocked = false;
    for (var i = 0; i < 5; i++) {
      unlocked = await save(successfulRound());
    }
    expect(unlocked, isTrue);
    expect((await repo.rewardTracker(profile.id)).availableRewards, 1);
  });

  test('abgebrochene Runde zählt nicht, Statistik bleibt', () async {
    final r = RoundSession(taskIds: ids);
    for (var i = 0; i < 15; i++) {
      if (r.isOver) break;
      r.answer(correct: false);
    }
    expect(r.status, RoundStatus.aborted);
    await save(r);
    expect((await repo.rewardTracker(profile.id)).progress, 0);
    expect((await db.select(db.rounds).get()).single.status, 'aborted');
    expect(await db.select(db.attemptEvents).get(), hasLength(15));
  });

  test('Einlösen ändert die Lernstatistik nicht', () async {
    for (var i = 0; i < 5; i++) {
      await save(successfulRound());
    }
    final videoId = await repo.addVideo(
        title: 'Test', source: 'youtube', reference: 'abc123');
    final before = (await db.select(db.taskResults).get()).length;
    await repo.redeemReward(profile.id, videoId);
    expect((await repo.rewardTracker(profile.id)).hasReward, isFalse);
    expect((await db.select(db.taskResults).get()).length, before);
    expect(await db.select(db.rounds).get(), hasLength(5));
    expect(await db.select(db.rewardRedemptions).get(), hasLength(1));
  });

  test('Schwierigkeit steigt nach fehlerfreien Aufgaben', () async {
    await save(successfulRound());
    expect(await repo.levelFor(profile, 'zaehlen_bis_5'), 3); // Start 1, +1 nach je 3 sauberen Aufgaben
  });

  test('Videos verwalten und Einstellungen', () async {
    final id = await repo.addVideo(
        title: 'A', source: 'local', reference: '/sdcard/a.mp4');
    expect(await repo.activeVideos(), hasLength(1));
    await repo.setVideoActive(id, false);
    expect(await repo.activeVideos(), isEmpty);
    await repo.deleteVideo(id);
    expect(await repo.allVideos(), isEmpty);
    await repo.putSetting('volume', '0.5');
    expect(await repo.setting('volume'), '0.5');
    expect(await repo.setting('fehlt'), isNull);
  });
}
