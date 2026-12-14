import 'package:flutter/foundation.dart';

import '../content/catalog.dart';
import '../content/task.dart';
import '../domain/round_session.dart';
import '../domain/task_meta.dart';
import '../domain/task_session.dart';

enum RoundStage {
  /// Merkphase: Bilder werden gezeigt, das Kind tippt "Weiter".
  memorize,

  /// Kind wählt eine Antwort.
  answering,

  /// Richtig gelöst: kurzer Jubel, dann weiter.
  celebrate,

  /// Lösung wird erklärt, danach kommt die Übungsaufgabe.
  explain,

  /// Aufgabe nicht bewältigt: Lösung zeigen, dann weiter.
  showSolution,

  /// Runde ist vorbei (erfolgreich, mit Fehlschlägen oder abgebrochen).
  finished,
}

/// Steuert eine Lernrunde. Hält den Zustand außerhalb der Widgets, damit
/// Drehen des Geräts nichts zurücksetzt.
class RoundController extends ChangeNotifier {
  RoundController({
    required this.worldId,
    required List<ChoiceTask> tasks,
    required this.builder,
    required this.onFinished,
  })  : _tasks = {for (final t in tasks) t.id: t},
        startedAt = DateTime.now(),
        session = RoundSession(taskIds: [for (final t in tasks) t.id]) {
    _current = _tasks[session.currentTaskId]!;
    stage = _initialStage(_current);
  }

  final String worldId;
  final DateTime startedAt;
  final RoundSession session;
  final Map<String, ChoiceTask> _tasks;
  final RoundBuilder builder;
  final Future<bool> Function(RoundSession round, DateTime startedAt)
      onFinished;

  late ChoiceTask _current;
  RoundStage stage = RoundStage.answering;
  TaskFeedback? lastFeedback;
  final Set<int> disabled = {};
  final Set<String> _usedPractice = {};

  /// Wurde durch diese Runde ein Video freigeschaltet?
  bool rewardUnlocked = false;

  ChoiceTask get current => _current;
  bool _practice = false;
  bool get isPractice => _practice;

  /// 1-basierte Nummer der aktuellen Aufgabe und Gesamtzahl.
  int get taskNumber => session.index + 1;
  int get taskCount => session.taskIds.length;

  /// Metadaten der gespielten Aufgaben für die Statistik.
  Map<String, TaskMeta> get metas => {for (final e in _tasks.entries) e.key: e.value.meta};

  RoundStage _initialStage(ChoiceTask t) =>
      t.memorize != null ? RoundStage.memorize : RoundStage.answering;

  /// Merkphase beenden.
  void doneMemorizing() {
    if (stage != RoundStage.memorize) return;
    stage = RoundStage.answering;
    notifyListeners();
  }

  void answer(int optionIndex) {
    if (stage != RoundStage.answering || disabled.contains(optionIndex)) return;
    final correct = optionIndex == _current.correct;
    final fb = session.answer(correct: correct);
    lastFeedback = fb;
    switch (fb) {
      case TaskFeedback.correct:
      case TaskFeedback.practiceCorrect:
        stage = RoundStage.celebrate;
      case TaskFeedback.hint:
      case TaskFeedback.practiceHint:
        break;
      case TaskFeedback.tip:
        _hideOneWrong();
      case TaskFeedback.explainAndPractice:
        stage = RoundStage.explain;
      case TaskFeedback.failed:
        stage = RoundStage.showSolution;
    }
    notifyListeners();
  }

  /// Das Kind überspringt die Aufgabe (zählt als nicht bewältigt).
  void skip() {
    if (stage != RoundStage.answering && stage != RoundStage.memorize) return;
    lastFeedback = session.skip();
    stage = RoundStage.showSolution;
    notifyListeners();
  }

  /// Weiter nach Jubel, Erklärung oder Lösung.
  Future<void> advance() async {
    switch (stage) {
      case RoundStage.explain:
        final main = _tasks[session.currentTaskId]!;
        _usedPractice.addAll({..._tasks.keys, main.id});
        _current = builder.practiceFor(main, usedIds: _usedPractice);
        _practice = true;
        _resetForNewTask();
      case RoundStage.celebrate:
      case RoundStage.showSolution:
        if (session.isOver) {
          rewardUnlocked = await onFinished(session, startedAt);
          stage = RoundStage.finished;
        } else {
          _current = _tasks[session.currentTaskId]!;
          _practice = false;
          _resetForNewTask();
        }
      default:
        return;
    }
    notifyListeners();
  }

  void _resetForNewTask() {
    disabled.clear();
    lastFeedback = null;
    stage = _initialStage(_current);
  }

  /// Der Tipp blendet eine falsche Antwort aus, lässt aber immer
  /// mindestens eine falsche stehen, damit die Hilfekette weiterlaufen kann.
  void _hideOneWrong() {
    final enabledWrong = [
      for (var i = 0; i < _current.options.length; i++)
        if (i != _current.correct && !disabled.contains(i)) i
    ];
    if (enabledWrong.length <= 1) return;
    for (var i = 0; i < _current.options.length; i++) {
      if (i != _current.correct && !disabled.contains(i)) {
        disabled.add(i);
        return;
      }
    }
  }
}
