/// Beschreibung einer Aufgabe für Statistik und Schwierigkeit.
class TaskMeta {
  const TaskMeta({
    required this.taskId,
    required this.worldId,
    required this.taskType,
    required this.skillId,
    required this.difficulty,
  });

  final String taskId;
  final String worldId;
  final String taskType;
  final String skillId;
  final int difficulty;
}
