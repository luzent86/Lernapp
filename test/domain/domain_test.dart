import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/domain/difficulty.dart';
import 'package:lerni/domain/reward_tracker.dart';
import 'package:lerni/domain/round_config.dart';
import 'package:lerni/domain/round_session.dart';
import 'package:lerni/domain/task_session.dart';

List<String> ids([int n = 6]) => List.generate(n, (i) => 't$i');

void solveClean(RoundSession r) => r.answer(correct: true);

/// Aufgabe komplett scheitern lassen: 3 Fehler + 2 Fehler in der Übung.
void failTask(RoundSession r) {
  for (var i = 0; i < 5; i++) {
    r.answer(correct: false);
  }
}

void main() {
  group('TaskSession', () {
    test('Hilfekette: Hinweis, Tipp, Erklärung, Übung gelöst', () {
      final t = TaskSession(const RoundConfig());
      expect(t.answer(correct: false), TaskFeedback.hint);
      expect(t.answer(correct: false), TaskFeedback.tip);
      expect(t.answer(correct: false), TaskFeedback.explainAndPractice);
      expect(t.phase, TaskPhase.practice);
      expect(t.answer(correct: true), TaskFeedback.practiceCorrect);
      expect(t.outcome, TaskOutcome.solvedAfterHelp);
      expect(t.hintsUsed, 3);
      expect(t.attempts.length, 4);
    });

    test('Übung mit einem Hinweis und dann richtig ist bewältigt', () {
      final t = TaskSession(const RoundConfig());
      for (var i = 0; i < 3; i++) {
        t.answer(correct: false);
      }
      expect(t.answer(correct: false), TaskFeedback.practiceHint);
      expect(t.answer(correct: true), TaskFeedback.practiceCorrect);
      expect(t.outcome, TaskOutcome.solvedAfterHelp);
    });

    test('Übung scheitert nach zweitem Fehler', () {
      final t = TaskSession(const RoundConfig());
      for (var i = 0; i < 3; i++) {
        t.answer(correct: false);
      }
      t.answer(correct: false);
      expect(t.answer(correct: false), TaskFeedback.failed);
      expect(t.outcome, TaskOutcome.failed);
    });

    test('Richtig nach einem Fehler in der Hauptaufgabe gilt als gelöst', () {
      final t = TaskSession(const RoundConfig());
      t.answer(correct: false);
      expect(t.answer(correct: true), TaskFeedback.correct);
      expect(t.outcome, TaskOutcome.solved);
      expect(t.hintsUsed, 1);
    });

    test('Überspringen zählt als nicht bewältigt', () {
      final t = TaskSession(const RoundConfig())..skip();
      expect(t.outcome, TaskOutcome.failed);
      expect(() => t.answer(correct: true), throwsStateError);
    });
  });

  group('RoundSession', () {
    test('braucht genau sechs Aufgaben', () {
      expect(() => RoundSession(taskIds: ids(5)), throwsArgumentError);
      expect(() => RoundSession(taskIds: ids(7)), throwsArgumentError);
    });

    test('sechs gelöste Aufgaben ergeben eine erfolgreiche Runde', () {
      final r = RoundSession(taskIds: ids());
      for (var i = 0; i < 6; i++) {
        expect(r.status, RoundStatus.running);
        solveClean(r);
      }
      expect(r.status, RoundStatus.succeeded);
      expect(r.finishedTasks.length, 6);
      expect(() => r.answer(correct: true), throwsStateError);
    });

    test('Aufgaben mit Hilfe zählen als bewältigt', () {
      final r = RoundSession(taskIds: ids());
      for (var i = 0; i < 3; i++) {
        r.answer(correct: false);
      }
      r.answer(correct: true);
      expect(r.failedTasks, 0);
      expect(r.index, 1);
    });

    test('drei nicht bewältigte Aufgaben brechen die Runde ab', () {
      final r = RoundSession(taskIds: ids());
      failTask(r);
      failTask(r);
      expect(r.status, RoundStatus.running);
      failTask(r);
      expect(r.status, RoundStatus.aborted);
      expect(r.failedTasks, 3);
    });

    test('Überspringen zählt für die Abbruchregel', () {
      final r = RoundSession(taskIds: ids());
      r.skip();
      r.skip();
      r.skip();
      expect(r.status, RoundStatus.aborted);
    });

    test('ein oder zwei Fehlschläge: Runde endet ohne Erfolg', () {
      final r = RoundSession(taskIds: ids());
      failTask(r);
      for (var i = 0; i < 5; i++) {
        solveClean(r);
      }
      expect(r.status, RoundStatus.completedWithFailures);
    });

    test('Neustart beginnt wieder mit sechs Aufgaben', () {
      final aborted = RoundSession(taskIds: ids());
      for (var i = 0; i < 3; i++) {
        failTask(aborted);
      }
      final again = RoundSession(taskIds: ids());
      expect(again.taskIds.length, 6);
      expect(again.status, RoundStatus.running);
    });
  });

  group('RewardTracker', () {
    test('nach fünf erfolgreichen Runden wird ein Video freigeschaltet', () {
      final t = RewardTracker();
      for (var i = 0; i < 4; i++) {
        expect(t.recordSuccessfulRound(), isFalse);
      }
      expect(t.hasReward, isFalse);
      expect(t.recordSuccessfulRound(), isTrue);
      expect(t.hasReward, isTrue);
      expect(t.progress, 0);
    });

    test('Einlösen verbraucht die Belohnung, nächste nach fünf weiteren', () {
      final t = RewardTracker();
      for (var i = 0; i < 5; i++) {
        t.recordSuccessfulRound();
      }
      t.redeem();
      expect(t.hasReward, isFalse);
      expect(() => t.redeem(), throwsStateError);
      for (var i = 0; i < 5; i++) {
        t.recordSuccessfulRound();
      }
      expect(t.availableRewards, 1);
    });
  });

  group('SkillDifficulty', () {
    test('Startstufe nach Alter', () {
      expect(SkillDifficulty(ageYears: 3).level, 1);
      expect(SkillDifficulty(ageYears: 4).level, 2);
      expect(SkillDifficulty(ageYears: 5).level, 3);
    });

    test('steigt schrittweise nach drei fehlerfreien Aufgaben', () {
      final d = SkillDifficulty(ageYears: 3);
      for (var i = 0; i < 2; i++) {
        d.record(clean: true, struggled: false);
      }
      expect(d.level, 1);
      d.record(clean: true, struggled: false);
      expect(d.level, 2);
    });

    test('sinkt nach zwei schwierigen Aufgaben, nie unter 1', () {
      final d = SkillDifficulty(ageYears: 4);
      d.record(clean: false, struggled: true);
      d.record(clean: false, struggled: true);
      expect(d.level, 1);
      d.record(clean: false, struggled: true);
      d.record(clean: false, struggled: true);
      expect(d.level, 1);
    });

    test('Hinweis-Aufgabe unterbricht Serien ohne Stufenwechsel', () {
      final d = SkillDifficulty(ageYears: 3);
      d.record(clean: true, struggled: false);
      d.record(clean: true, struggled: false);
      d.record(clean: false, struggled: false);
      d.record(clean: true, struggled: false);
      expect(d.level, 1);
    });
  });
}
