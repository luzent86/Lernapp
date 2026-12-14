import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

/// Kinderprofil. Im MVP gibt es genau eines, das Schema erlaubt mehrere.
class ChildProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withDefault(const Constant('Kind'))();
  IntColumn get ageYears => integer().withDefault(const Constant(4))();
}

/// Lernrunden mit Status: running, succeeded, completedWithFailures, aborted.
class Rounds extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId => integer().references(ChildProfiles, #id)();
  TextColumn get worldId => text()();
  TextColumn get status => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
}

/// Ergebnis pro Aufgabe einer Runde (für Statistik und Fähigkeiten).
class TaskResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get roundId => integer().references(Rounds, #id)();
  TextColumn get taskId => text()();
  TextColumn get worldId => text()();
  TextColumn get taskType => text()();
  TextColumn get skillId => text()();
  IntColumn get difficulty => integer()();

  /// solved, solvedAfterHelp, failed
  TextColumn get outcome => text()();
  IntColumn get hintsUsed => integer()();
  IntColumn get wrongAnswers => integer()();
  DateTimeColumn get finishedAt => dateTime()();
}

/// Einzelne Antwortversuche (inkl. Hinweise und Übungsrunde).
class AttemptEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get roundId => integer().references(Rounds, #id)();
  TextColumn get taskId => text()();
  TextColumn get phase => text()();
  BoolColumn get correct => boolean()();
  TextColumn get feedback => text()();
  DateTimeColumn get at => dateTime()();
}

/// Aktuelle Schwierigkeitsstufe pro Fähigkeit.
class SkillLevels extends Table {
  IntColumn get profileId => integer().references(ChildProfiles, #id)();
  TextColumn get skillId => text()();
  IntColumn get level => integer()();
  IntColumn get cleanStreak => integer().withDefault(const Constant(0))();
  IntColumn get struggleStreak => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {profileId, skillId};
}

/// Belohnungsfortschritt, bewusst getrennt von der Lernstatistik.
class RewardStates extends Table {
  IntColumn get profileId => integer().references(ChildProfiles, #id)();
  IntColumn get progress => integer().withDefault(const Constant(0))();
  IntColumn get availableRewards => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {profileId};
}

/// Videos der Eltern. source: youtube oder local.
class Videos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get source => text()();

  /// YouTube-Video-ID oder lokaler Dateipfad.
  TextColumn get reference => text()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}

/// Eingelöste Videobelohnungen.
class RewardRedemptions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId => integer().references(ChildProfiles, #id)();
  IntColumn get videoId => integer().references(Videos, #id)();
  DateTimeColumn get redeemedAt => dateTime()();
}

/// Einstellungen als Schlüssel/Wert (PIN-Hash, Lautstärke, aktive Welten ...).
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(tables: [
  ChildProfiles,
  Rounds,
  TaskResults,
  AttemptEvents,
  SkillLevels,
  RewardStates,
  Videos,
  RewardRedemptions,
  Settings,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Datei-Datenbank auf dem Gerät.
  factory AppDatabase.onDevice() => AppDatabase(LazyDatabase(() async {
        final dir = await getApplicationDocumentsDirectory();
        return NativeDatabase.createInBackground(
          File(p.join(dir.path, 'lerni.sqlite')),
        );
      }));

  @override
  int get schemaVersion => 1;
}
