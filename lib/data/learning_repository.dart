import 'package:drift/drift.dart';

import '../domain/difficulty.dart';
import '../domain/reward_tracker.dart';
import '../domain/round_config.dart';
import '../domain/round_session.dart';
import '../domain/task_meta.dart';
import '../domain/task_session.dart';
import 'database.dart';

/// Speichert Runden, Statistik, Fähigkeiten und Belohnungsstand.
///
/// Lernstatistik (Rounds, TaskResults, AttemptEvents) und Belohnungsstand
/// (RewardStates, RewardRedemptions) liegen in getrennten Tabellen. Das
/// Einlösen einer Belohnung ändert nie die Lernhistorie.
class LearningRepository {
  LearningRepository(this.db, {this.config = const RoundConfig()});

  final AppDatabase db;
  final RoundConfig config;

  /// Liefert das (einzige) Kinderprofil, legt es beim ersten Start an.
  Future<ChildProfile> ensureProfile({int ageYears = 4}) async {
    final existing = await db.select(db.childProfiles).get();
    if (existing.isNotEmpty) return existing.first;
    final id = await db
        .into(db.childProfiles)
        .insert(ChildProfilesCompanion.insert(ageYears: Value(ageYears)));
    await db
        .into(db.rewardStates)
        .insert(RewardStatesCompanion.insert(profileId: Value(id)));
    return (db.select(db.childProfiles)..where((t) => t.id.equals(id)))
        .getSingle();
  }

  Future<void> setAge(int profileId, int ageYears) =>
      (db.update(db.childProfiles)..where((t) => t.id.equals(profileId)))
          .write(ChildProfilesCompanion(ageYears: Value(ageYears)));

  /// Aktuelle Stufe einer Fähigkeit, sonst Startstufe nach Alter.
  Future<int> levelFor(ChildProfile profile, String skillId) async {
    final row = await (db.select(db.skillLevels)
          ..where((t) =>
              t.profileId.equals(profile.id) & t.skillId.equals(skillId)))
        .getSingleOrNull();
    return row?.level ?? SkillDifficulty(ageYears: profile.ageYears).level;
  }

  Future<RewardTracker> rewardTracker(int profileId) async {
    final row = await (db.select(db.rewardStates)
          ..where((t) => t.profileId.equals(profileId)))
        .getSingle();
    return RewardTracker(
      config: config,
      progress: row.progress,
      availableRewards: row.availableRewards,
    );
  }

  /// Speichert eine beendete Runde komplett (Statistik, Fähigkeiten, Belohnung).
  /// Gibt true zurück, wenn dadurch ein Video freigeschaltet wurde.
  Future<bool> saveFinishedRound({
    required ChildProfile profile,
    required String worldId,
    required RoundSession round,
    required Map<String, TaskMeta> metas,
    required DateTime startedAt,
    DateTime? now,
  }) {
    if (!round.isOver) {
      throw StateError('Nur beendete Runden können gespeichert werden.');
    }
    final at = now ?? DateTime.now();
    return db.transaction(() async {
      final roundId = await db.into(db.rounds).insert(RoundsCompanion.insert(
            profileId: profile.id,
            worldId: worldId,
            status: round.status.name,
            startedAt: startedAt,
            endedAt: Value(at),
          ));

      for (final finished in round.finishedTasks) {
        final meta = metas[finished.taskId]!;
        final s = finished.session;
        await db.into(db.taskResults).insert(TaskResultsCompanion.insert(
              roundId: roundId,
              taskId: meta.taskId,
              worldId: meta.worldId,
              taskType: meta.taskType,
              skillId: meta.skillId,
              difficulty: meta.difficulty,
              outcome: s.outcome!.name,
              hintsUsed: s.hintsUsed,
              wrongAnswers: s.wrongAnswers,
              finishedAt: at,
            ));
        for (final a in s.attempts) {
          await db.into(db.attemptEvents).insert(AttemptEventsCompanion.insert(
                roundId: roundId,
                taskId: meta.taskId,
                phase: a.phase.name,
                correct: a.correct,
                feedback: a.feedback.name,
                at: at,
              ));
        }
        await _updateSkillLevel(profile, meta, s);
      }

      var unlocked = false;
      if (round.status == RoundStatus.succeeded) {
        final tracker = await rewardTracker(profile.id);
        unlocked = tracker.recordSuccessfulRound();
        await _saveReward(profile.id, tracker);
      }
      return unlocked;
    });
  }

  Future<void> _updateSkillLevel(
      ChildProfile profile, TaskMeta meta, TaskSession s) async {
    final row = await (db.select(db.skillLevels)
          ..where((t) =>
              t.profileId.equals(profile.id) & t.skillId.equals(meta.skillId)))
        .getSingleOrNull();
    final d = SkillDifficulty(
      ageYears: profile.ageYears,
      level: row?.level,
      cleanStreak: row?.cleanStreak ?? 0,
      struggleStreak: row?.struggleStreak ?? 0,
    );
    final clean = s.outcome == TaskOutcome.solved && s.wrongAnswers == 0;
    final struggled = s.outcome != TaskOutcome.solved;
    d.record(clean: clean, struggled: struggled);
    await db.into(db.skillLevels).insertOnConflictUpdate(
          SkillLevelsCompanion.insert(
            profileId: profile.id,
            skillId: meta.skillId,
            level: d.level,
            cleanStreak: Value(d.cleanStreak),
            struggleStreak: Value(d.struggleStreak),
          ),
        );
  }

  Future<void> _saveReward(int profileId, RewardTracker t) =>
      (db.update(db.rewardStates)..where((r) => r.profileId.equals(profileId)))
          .write(RewardStatesCompanion(
        progress: Value(t.progress),
        availableRewards: Value(t.availableRewards),
      ));

  /// Löst eine Belohnung mit einem Video ein. Lernstatistik bleibt unberührt.
  Future<void> redeemReward(int profileId, int videoId, {DateTime? now}) {
    return db.transaction(() async {
      final tracker = await rewardTracker(profileId);
      tracker.redeem();
      await _saveReward(profileId, tracker);
      await db
          .into(db.rewardRedemptions)
          .insert(RewardRedemptionsCompanion.insert(
            profileId: profileId,
            videoId: videoId,
            redeemedAt: now ?? DateTime.now(),
          ));
    });
  }

  // --- Videos (Elternbereich) ---

  Future<int> addVideo(
          {required String title,
          required String source,
          required String reference}) =>
      db.into(db.videos).insert(VideosCompanion.insert(
          title: title, source: source, reference: reference));

  Future<void> setVideoActive(int id, bool active) =>
      (db.update(db.videos)..where((v) => v.id.equals(id)))
          .write(VideosCompanion(active: Value(active)));

  Future<void> deleteVideo(int id) =>
      (db.delete(db.videos)..where((v) => v.id.equals(id))).go();

  Future<List<Video>> allVideos() => db.select(db.videos).get();

  Future<List<Video>> activeVideos() =>
      (db.select(db.videos)..where((v) => v.active.equals(true))).get();

  // --- Einstellungen ---

  Future<String?> setting(String key) async {
    final row = await (db.select(db.settings)..where((s) => s.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> putSetting(String key, String value) => db
      .into(db.settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));
}
