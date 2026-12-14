import 'round_config.dart';
import 'task_session.dart';

enum RoundStatus {
  running,

  /// Alle Aufgaben bewältigt: zählt für die Videobelohnung.
  succeeded,

  /// Alle Aufgaben gespielt, aber 1–2 nicht bewältigt: zählt nicht.
  completedWithFailures,

  /// Zu viele nicht bewältigte Aufgaben: Runde abgebrochen.
  aborted,
}

/// Eine Lernrunde mit genau [RoundConfig.tasksPerRound] Aufgaben.
class RoundSession {
  RoundSession({required this.taskIds, this.config = const RoundConfig()}) {
    if (taskIds.length != config.tasksPerRound) {
      throw ArgumentError(
        'Eine Runde braucht genau ${config.tasksPerRound} Aufgaben, '
        'bekommen: ${taskIds.length}.',
      );
    }
    _current = TaskSession(config);
  }

  final List<String> taskIds;
  final RoundConfig config;

  /// Abgeschlossene Aufgaben in Reihenfolge, für die Statistik.
  final List<({String taskId, TaskSession session})> finishedTasks = [];

  late TaskSession _current;
  int _index = 0;
  RoundStatus _status = RoundStatus.running;

  RoundStatus get status => _status;
  bool get isOver => _status != RoundStatus.running;
  int get index => _index;
  String get currentTaskId => taskIds[_index];
  TaskSession get currentTask => _current;
  int get failedTasks =>
      finishedTasks.where((t) => t.session.outcome == TaskOutcome.failed).length;

  /// Antwort des Kindes auf die aktuelle Aufgabe.
  TaskFeedback answer({required bool correct}) {
    _ensureRunning();
    final feedback = _current.answer(correct: correct);
    _afterInput();
    return feedback;
  }

  /// Aufgabe ausdrücklich überspringen (zählt als nicht bewältigt).
  TaskFeedback skip() {
    _ensureRunning();
    final feedback = _current.skip();
    _afterInput();
    return feedback;
  }

  void _afterInput() {
    if (!_current.isFinished) return;
    finishedTasks.add((taskId: taskIds[_index], session: _current));
    if (failedTasks >= config.abortAfterFailedTasks) {
      _status = RoundStatus.aborted;
      return;
    }
    if (finishedTasks.length == taskIds.length) {
      _status = failedTasks == 0
          ? RoundStatus.succeeded
          : RoundStatus.completedWithFailures;
      return;
    }
    _index++;
    _current = TaskSession(config);
  }

  void _ensureRunning() {
    if (isOver) throw StateError('Die Runde ist bereits beendet.');
  }
}
