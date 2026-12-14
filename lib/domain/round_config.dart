/// Einstellbare Regeln für Runden, Fehlerbehandlung und Belohnungen.
class RoundConfig {
  const RoundConfig({
    this.tasksPerRound = 6,
    this.abortAfterFailedTasks = 3,
    this.wrongAnswersBeforeExplanation = 3,
    this.practiceWrongAnswersAllowed = 1,
    this.roundsPerReward = 5,
  });

  /// Anzahl Aufgaben pro Lernrunde.
  final int tasksPerRound;

  /// Anzahl nicht bewältigter Aufgaben, bei der die Runde abgebrochen wird.
  final int abortAfterFailedTasks;

  /// Fehlversuche, nach denen die Lösung erklärt wird (1. Hinweis, 2. Tipp, 3. Erklärung).
  final int wrongAnswersBeforeExplanation;

  /// Wie viele Fehlversuche (= Hinweise) in der Übungsaufgabe erlaubt sind.
  final int practiceWrongAnswersAllowed;

  /// Erfolgreiche Runden bis zur nächsten Videobelohnung.
  final int roundsPerReward;
}
