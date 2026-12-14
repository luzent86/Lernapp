import 'round_config.dart';

/// Rückmeldung, die das Kind nach einer Eingabe bekommt.
enum TaskFeedback {
  /// Richtig beim ersten Mal oder nach Hilfe in der Hauptaufgabe (kommt nur ohne Fehler vor).
  correct,

  /// Erster Fehlversuch: freundlicher Hinweis.
  hint,

  /// Zweiter Fehlversuch: Saurio gibt einen Tipp.
  tip,

  /// Dritter Fehlversuch: Lösung wird erklärt, danach folgt eine Übungsaufgabe.
  explainAndPractice,

  /// Übungsaufgabe: Fehlversuch, Hinweis wird gegeben.
  practiceHint,

  /// Übungsaufgabe richtig gelöst, Aufgabe bewältigt.
  practiceCorrect,

  /// Übung gescheitert oder übersprungen: Aufgabe nicht bewältigt.
  failed,
}

enum TaskPhase { main, practice, finished }

enum TaskOutcome {
  /// Hauptaufgabe wurde gelöst (evtl. nach Hinweisen/Tipp).
  solved,

  /// Nach Erklärung in der Übungsaufgabe gelöst.
  solvedAfterHelp,

  /// Nicht bewältigt (Übung gescheitert oder übersprungen).
  failed,
}

/// Ein einzelner Versuch, für die Statistik.
class AttemptRecord {
  const AttemptRecord({
    required this.phase,
    required this.correct,
    required this.feedback,
  });

  final TaskPhase phase;
  final bool correct;
  final TaskFeedback feedback;
}

/// Hilfekette für eine einzelne Aufgabe.
///
/// Ablauf: Hauptaufgabe mit bis zu [RoundConfig.wrongAnswersBeforeExplanation]
/// Fehlversuchen (Hinweis, Tipp, Erklärung), danach eine Übungsaufgabe.
/// Die Aufgabe gilt als bewältigt, sobald sie (Haupt- oder Übungsaufgabe)
/// richtig gelöst wurde; sonst als nicht bewältigt.
class TaskSession {
  TaskSession(this.config);

  final RoundConfig config;
  final List<AttemptRecord> attempts = [];

  TaskPhase _phase = TaskPhase.main;
  TaskOutcome? _outcome;
  int _mainWrong = 0;
  int _practiceWrong = 0;

  TaskPhase get phase => _phase;
  TaskOutcome? get outcome => _outcome;
  bool get isFinished => _phase == TaskPhase.finished;
  int get wrongAnswers => _mainWrong + _practiceWrong;

  /// Anzahl der gegebenen Hinweise/Tipps/Erklärungen.
  int hintsUsed = 0;

  TaskFeedback answer({required bool correct}) {
    if (isFinished) {
      throw StateError('Aufgabe ist bereits abgeschlossen.');
    }
    final phaseBefore = _phase;
    final feedback =
        phaseBefore == TaskPhase.main ? _answerMain(correct) : _answerPractice(correct);
    attempts.add(AttemptRecord(
      phase: phaseBefore,
      correct: correct,
      feedback: feedback,
    ));
    return feedback;
  }

  /// Das Kind überspringt die Aufgabe ausdrücklich: gilt als nicht bewältigt.
  TaskFeedback skip() {
    if (isFinished) {
      throw StateError('Aufgabe ist bereits abgeschlossen.');
    }
    final phaseBefore = _phase;
    _finish(TaskOutcome.failed);
    attempts.add(AttemptRecord(
      phase: phaseBefore,
      correct: false,
      feedback: TaskFeedback.failed,
    ));
    return TaskFeedback.failed;
  }

  TaskFeedback _answerMain(bool correct) {
    if (correct) {
      _finish(TaskOutcome.solved);
      return TaskFeedback.correct;
    }
    _mainWrong++;
    hintsUsed++;
    if (_mainWrong >= config.wrongAnswersBeforeExplanation) {
      _phase = TaskPhase.practice;
      return TaskFeedback.explainAndPractice;
    }
    return _mainWrong == 1 ? TaskFeedback.hint : TaskFeedback.tip;
  }

  TaskFeedback _answerPractice(bool correct) {
    if (correct) {
      _finish(TaskOutcome.solvedAfterHelp);
      return TaskFeedback.practiceCorrect;
    }
    _practiceWrong++;
    if (_practiceWrong > config.practiceWrongAnswersAllowed) {
      _finish(TaskOutcome.failed);
      return TaskFeedback.failed;
    }
    hintsUsed++;
    return TaskFeedback.practiceHint;
  }

  void _finish(TaskOutcome outcome) {
    _outcome = outcome;
    _phase = TaskPhase.finished;
  }
}
