// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ChildProfilesTable extends ChildProfiles
    with TableInfo<$ChildProfilesTable, ChildProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChildProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Kind'),
  );
  static const VerificationMeta _ageYearsMeta = const VerificationMeta(
    'ageYears',
  );
  @override
  late final GeneratedColumn<int> ageYears = GeneratedColumn<int>(
    'age_years',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, ageYears];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'child_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChildProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('age_years')) {
      context.handle(
        _ageYearsMeta,
        ageYears.isAcceptableOrUnknown(data['age_years']!, _ageYearsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChildProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChildProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      ageYears: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age_years'],
      )!,
    );
  }

  @override
  $ChildProfilesTable createAlias(String alias) {
    return $ChildProfilesTable(attachedDatabase, alias);
  }
}

class ChildProfile extends DataClass implements Insertable<ChildProfile> {
  final int id;
  final String name;
  final int ageYears;
  const ChildProfile({
    required this.id,
    required this.name,
    required this.ageYears,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['age_years'] = Variable<int>(ageYears);
    return map;
  }

  ChildProfilesCompanion toCompanion(bool nullToAbsent) {
    return ChildProfilesCompanion(
      id: Value(id),
      name: Value(name),
      ageYears: Value(ageYears),
    );
  }

  factory ChildProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChildProfile(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      ageYears: serializer.fromJson<int>(json['ageYears']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'ageYears': serializer.toJson<int>(ageYears),
    };
  }

  ChildProfile copyWith({int? id, String? name, int? ageYears}) => ChildProfile(
    id: id ?? this.id,
    name: name ?? this.name,
    ageYears: ageYears ?? this.ageYears,
  );
  ChildProfile copyWithCompanion(ChildProfilesCompanion data) {
    return ChildProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      ageYears: data.ageYears.present ? data.ageYears.value : this.ageYears,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChildProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ageYears: $ageYears')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, ageYears);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChildProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.ageYears == this.ageYears);
}

class ChildProfilesCompanion extends UpdateCompanion<ChildProfile> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> ageYears;
  const ChildProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.ageYears = const Value.absent(),
  });
  ChildProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.ageYears = const Value.absent(),
  });
  static Insertable<ChildProfile> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? ageYears,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (ageYears != null) 'age_years': ageYears,
    });
  }

  ChildProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? ageYears,
  }) {
    return ChildProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      ageYears: ageYears ?? this.ageYears,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (ageYears.present) {
      map['age_years'] = Variable<int>(ageYears.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChildProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ageYears: $ageYears')
          ..write(')'))
        .toString();
  }
}

class $RoundsTable extends Rounds with TableInfo<$RoundsTable, Round> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoundsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES child_profiles (id)',
    ),
  );
  static const VerificationMeta _worldIdMeta = const VerificationMeta(
    'worldId',
  );
  @override
  late final GeneratedColumn<String> worldId = GeneratedColumn<String>(
    'world_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    worldId,
    status,
    startedAt,
    endedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rounds';
  @override
  VerificationContext validateIntegrity(
    Insertable<Round> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('world_id')) {
      context.handle(
        _worldIdMeta,
        worldId.isAcceptableOrUnknown(data['world_id']!, _worldIdMeta),
      );
    } else if (isInserting) {
      context.missing(_worldIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Round map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Round(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      worldId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}world_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
    );
  }

  @override
  $RoundsTable createAlias(String alias) {
    return $RoundsTable(attachedDatabase, alias);
  }
}

class Round extends DataClass implements Insertable<Round> {
  final int id;
  final int profileId;
  final String worldId;
  final String status;
  final DateTime startedAt;
  final DateTime? endedAt;
  const Round({
    required this.id,
    required this.profileId,
    required this.worldId,
    required this.status,
    required this.startedAt,
    this.endedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['world_id'] = Variable<String>(worldId);
    map['status'] = Variable<String>(status);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    return map;
  }

  RoundsCompanion toCompanion(bool nullToAbsent) {
    return RoundsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      worldId: Value(worldId),
      status: Value(status),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
    );
  }

  factory Round.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Round(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      worldId: serializer.fromJson<String>(json['worldId']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'worldId': serializer.toJson<String>(worldId),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
    };
  }

  Round copyWith({
    int? id,
    int? profileId,
    String? worldId,
    String? status,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
  }) => Round(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    worldId: worldId ?? this.worldId,
    status: status ?? this.status,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
  );
  Round copyWithCompanion(RoundsCompanion data) {
    return Round(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      worldId: data.worldId.present ? data.worldId.value : this.worldId,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Round(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('worldId: $worldId, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, profileId, worldId, status, startedAt, endedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Round &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.worldId == this.worldId &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt);
}

class RoundsCompanion extends UpdateCompanion<Round> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<String> worldId;
  final Value<String> status;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  const RoundsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.worldId = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
  });
  RoundsCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    required String worldId,
    required String status,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
  }) : profileId = Value(profileId),
       worldId = Value(worldId),
       status = Value(status),
       startedAt = Value(startedAt);
  static Insertable<Round> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<String>? worldId,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (worldId != null) 'world_id': worldId,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
    });
  }

  RoundsCompanion copyWith({
    Value<int>? id,
    Value<int>? profileId,
    Value<String>? worldId,
    Value<String>? status,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
  }) {
    return RoundsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      worldId: worldId ?? this.worldId,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (worldId.present) {
      map['world_id'] = Variable<String>(worldId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoundsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('worldId: $worldId, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt')
          ..write(')'))
        .toString();
  }
}

class $TaskResultsTable extends TaskResults
    with TableInfo<$TaskResultsTable, TaskResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _roundIdMeta = const VerificationMeta(
    'roundId',
  );
  @override
  late final GeneratedColumn<int> roundId = GeneratedColumn<int>(
    'round_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rounds (id)',
    ),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _worldIdMeta = const VerificationMeta(
    'worldId',
  );
  @override
  late final GeneratedColumn<String> worldId = GeneratedColumn<String>(
    'world_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskTypeMeta = const VerificationMeta(
    'taskType',
  );
  @override
  late final GeneratedColumn<String> taskType = GeneratedColumn<String>(
    'task_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillIdMeta = const VerificationMeta(
    'skillId',
  );
  @override
  late final GeneratedColumn<String> skillId = GeneratedColumn<String>(
    'skill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hintsUsedMeta = const VerificationMeta(
    'hintsUsed',
  );
  @override
  late final GeneratedColumn<int> hintsUsed = GeneratedColumn<int>(
    'hints_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wrongAnswersMeta = const VerificationMeta(
    'wrongAnswers',
  );
  @override
  late final GeneratedColumn<int> wrongAnswers = GeneratedColumn<int>(
    'wrong_answers',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
    'finished_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roundId,
    taskId,
    worldId,
    taskType,
    skillId,
    difficulty,
    outcome,
    hintsUsed,
    wrongAnswers,
    finishedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('round_id')) {
      context.handle(
        _roundIdMeta,
        roundId.isAcceptableOrUnknown(data['round_id']!, _roundIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roundIdMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('world_id')) {
      context.handle(
        _worldIdMeta,
        worldId.isAcceptableOrUnknown(data['world_id']!, _worldIdMeta),
      );
    } else if (isInserting) {
      context.missing(_worldIdMeta);
    }
    if (data.containsKey('task_type')) {
      context.handle(
        _taskTypeMeta,
        taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_taskTypeMeta);
    }
    if (data.containsKey('skill_id')) {
      context.handle(
        _skillIdMeta,
        skillId.isAcceptableOrUnknown(data['skill_id']!, _skillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_skillIdMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('hints_used')) {
      context.handle(
        _hintsUsedMeta,
        hintsUsed.isAcceptableOrUnknown(data['hints_used']!, _hintsUsedMeta),
      );
    } else if (isInserting) {
      context.missing(_hintsUsedMeta);
    }
    if (data.containsKey('wrong_answers')) {
      context.handle(
        _wrongAnswersMeta,
        wrongAnswers.isAcceptableOrUnknown(
          data['wrong_answers']!,
          _wrongAnswersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_wrongAnswersMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_finishedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      roundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}round_id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      worldId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}world_id'],
      )!,
      taskType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_type'],
      )!,
      skillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_id'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      )!,
      hintsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hints_used'],
      )!,
      wrongAnswers: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wrong_answers'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_at'],
      )!,
    );
  }

  @override
  $TaskResultsTable createAlias(String alias) {
    return $TaskResultsTable(attachedDatabase, alias);
  }
}

class TaskResult extends DataClass implements Insertable<TaskResult> {
  final int id;
  final int roundId;
  final String taskId;
  final String worldId;
  final String taskType;
  final String skillId;
  final int difficulty;

  /// solved, solvedAfterHelp, failed
  final String outcome;
  final int hintsUsed;
  final int wrongAnswers;
  final DateTime finishedAt;
  const TaskResult({
    required this.id,
    required this.roundId,
    required this.taskId,
    required this.worldId,
    required this.taskType,
    required this.skillId,
    required this.difficulty,
    required this.outcome,
    required this.hintsUsed,
    required this.wrongAnswers,
    required this.finishedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['round_id'] = Variable<int>(roundId);
    map['task_id'] = Variable<String>(taskId);
    map['world_id'] = Variable<String>(worldId);
    map['task_type'] = Variable<String>(taskType);
    map['skill_id'] = Variable<String>(skillId);
    map['difficulty'] = Variable<int>(difficulty);
    map['outcome'] = Variable<String>(outcome);
    map['hints_used'] = Variable<int>(hintsUsed);
    map['wrong_answers'] = Variable<int>(wrongAnswers);
    map['finished_at'] = Variable<DateTime>(finishedAt);
    return map;
  }

  TaskResultsCompanion toCompanion(bool nullToAbsent) {
    return TaskResultsCompanion(
      id: Value(id),
      roundId: Value(roundId),
      taskId: Value(taskId),
      worldId: Value(worldId),
      taskType: Value(taskType),
      skillId: Value(skillId),
      difficulty: Value(difficulty),
      outcome: Value(outcome),
      hintsUsed: Value(hintsUsed),
      wrongAnswers: Value(wrongAnswers),
      finishedAt: Value(finishedAt),
    );
  }

  factory TaskResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskResult(
      id: serializer.fromJson<int>(json['id']),
      roundId: serializer.fromJson<int>(json['roundId']),
      taskId: serializer.fromJson<String>(json['taskId']),
      worldId: serializer.fromJson<String>(json['worldId']),
      taskType: serializer.fromJson<String>(json['taskType']),
      skillId: serializer.fromJson<String>(json['skillId']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      outcome: serializer.fromJson<String>(json['outcome']),
      hintsUsed: serializer.fromJson<int>(json['hintsUsed']),
      wrongAnswers: serializer.fromJson<int>(json['wrongAnswers']),
      finishedAt: serializer.fromJson<DateTime>(json['finishedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'roundId': serializer.toJson<int>(roundId),
      'taskId': serializer.toJson<String>(taskId),
      'worldId': serializer.toJson<String>(worldId),
      'taskType': serializer.toJson<String>(taskType),
      'skillId': serializer.toJson<String>(skillId),
      'difficulty': serializer.toJson<int>(difficulty),
      'outcome': serializer.toJson<String>(outcome),
      'hintsUsed': serializer.toJson<int>(hintsUsed),
      'wrongAnswers': serializer.toJson<int>(wrongAnswers),
      'finishedAt': serializer.toJson<DateTime>(finishedAt),
    };
  }

  TaskResult copyWith({
    int? id,
    int? roundId,
    String? taskId,
    String? worldId,
    String? taskType,
    String? skillId,
    int? difficulty,
    String? outcome,
    int? hintsUsed,
    int? wrongAnswers,
    DateTime? finishedAt,
  }) => TaskResult(
    id: id ?? this.id,
    roundId: roundId ?? this.roundId,
    taskId: taskId ?? this.taskId,
    worldId: worldId ?? this.worldId,
    taskType: taskType ?? this.taskType,
    skillId: skillId ?? this.skillId,
    difficulty: difficulty ?? this.difficulty,
    outcome: outcome ?? this.outcome,
    hintsUsed: hintsUsed ?? this.hintsUsed,
    wrongAnswers: wrongAnswers ?? this.wrongAnswers,
    finishedAt: finishedAt ?? this.finishedAt,
  );
  TaskResult copyWithCompanion(TaskResultsCompanion data) {
    return TaskResult(
      id: data.id.present ? data.id.value : this.id,
      roundId: data.roundId.present ? data.roundId.value : this.roundId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      worldId: data.worldId.present ? data.worldId.value : this.worldId,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      skillId: data.skillId.present ? data.skillId.value : this.skillId,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      hintsUsed: data.hintsUsed.present ? data.hintsUsed.value : this.hintsUsed,
      wrongAnswers: data.wrongAnswers.present
          ? data.wrongAnswers.value
          : this.wrongAnswers,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskResult(')
          ..write('id: $id, ')
          ..write('roundId: $roundId, ')
          ..write('taskId: $taskId, ')
          ..write('worldId: $worldId, ')
          ..write('taskType: $taskType, ')
          ..write('skillId: $skillId, ')
          ..write('difficulty: $difficulty, ')
          ..write('outcome: $outcome, ')
          ..write('hintsUsed: $hintsUsed, ')
          ..write('wrongAnswers: $wrongAnswers, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roundId,
    taskId,
    worldId,
    taskType,
    skillId,
    difficulty,
    outcome,
    hintsUsed,
    wrongAnswers,
    finishedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskResult &&
          other.id == this.id &&
          other.roundId == this.roundId &&
          other.taskId == this.taskId &&
          other.worldId == this.worldId &&
          other.taskType == this.taskType &&
          other.skillId == this.skillId &&
          other.difficulty == this.difficulty &&
          other.outcome == this.outcome &&
          other.hintsUsed == this.hintsUsed &&
          other.wrongAnswers == this.wrongAnswers &&
          other.finishedAt == this.finishedAt);
}

class TaskResultsCompanion extends UpdateCompanion<TaskResult> {
  final Value<int> id;
  final Value<int> roundId;
  final Value<String> taskId;
  final Value<String> worldId;
  final Value<String> taskType;
  final Value<String> skillId;
  final Value<int> difficulty;
  final Value<String> outcome;
  final Value<int> hintsUsed;
  final Value<int> wrongAnswers;
  final Value<DateTime> finishedAt;
  const TaskResultsCompanion({
    this.id = const Value.absent(),
    this.roundId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.worldId = const Value.absent(),
    this.taskType = const Value.absent(),
    this.skillId = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.outcome = const Value.absent(),
    this.hintsUsed = const Value.absent(),
    this.wrongAnswers = const Value.absent(),
    this.finishedAt = const Value.absent(),
  });
  TaskResultsCompanion.insert({
    this.id = const Value.absent(),
    required int roundId,
    required String taskId,
    required String worldId,
    required String taskType,
    required String skillId,
    required int difficulty,
    required String outcome,
    required int hintsUsed,
    required int wrongAnswers,
    required DateTime finishedAt,
  }) : roundId = Value(roundId),
       taskId = Value(taskId),
       worldId = Value(worldId),
       taskType = Value(taskType),
       skillId = Value(skillId),
       difficulty = Value(difficulty),
       outcome = Value(outcome),
       hintsUsed = Value(hintsUsed),
       wrongAnswers = Value(wrongAnswers),
       finishedAt = Value(finishedAt);
  static Insertable<TaskResult> custom({
    Expression<int>? id,
    Expression<int>? roundId,
    Expression<String>? taskId,
    Expression<String>? worldId,
    Expression<String>? taskType,
    Expression<String>? skillId,
    Expression<int>? difficulty,
    Expression<String>? outcome,
    Expression<int>? hintsUsed,
    Expression<int>? wrongAnswers,
    Expression<DateTime>? finishedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roundId != null) 'round_id': roundId,
      if (taskId != null) 'task_id': taskId,
      if (worldId != null) 'world_id': worldId,
      if (taskType != null) 'task_type': taskType,
      if (skillId != null) 'skill_id': skillId,
      if (difficulty != null) 'difficulty': difficulty,
      if (outcome != null) 'outcome': outcome,
      if (hintsUsed != null) 'hints_used': hintsUsed,
      if (wrongAnswers != null) 'wrong_answers': wrongAnswers,
      if (finishedAt != null) 'finished_at': finishedAt,
    });
  }

  TaskResultsCompanion copyWith({
    Value<int>? id,
    Value<int>? roundId,
    Value<String>? taskId,
    Value<String>? worldId,
    Value<String>? taskType,
    Value<String>? skillId,
    Value<int>? difficulty,
    Value<String>? outcome,
    Value<int>? hintsUsed,
    Value<int>? wrongAnswers,
    Value<DateTime>? finishedAt,
  }) {
    return TaskResultsCompanion(
      id: id ?? this.id,
      roundId: roundId ?? this.roundId,
      taskId: taskId ?? this.taskId,
      worldId: worldId ?? this.worldId,
      taskType: taskType ?? this.taskType,
      skillId: skillId ?? this.skillId,
      difficulty: difficulty ?? this.difficulty,
      outcome: outcome ?? this.outcome,
      hintsUsed: hintsUsed ?? this.hintsUsed,
      wrongAnswers: wrongAnswers ?? this.wrongAnswers,
      finishedAt: finishedAt ?? this.finishedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (roundId.present) {
      map['round_id'] = Variable<int>(roundId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (worldId.present) {
      map['world_id'] = Variable<String>(worldId.value);
    }
    if (taskType.present) {
      map['task_type'] = Variable<String>(taskType.value);
    }
    if (skillId.present) {
      map['skill_id'] = Variable<String>(skillId.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (hintsUsed.present) {
      map['hints_used'] = Variable<int>(hintsUsed.value);
    }
    if (wrongAnswers.present) {
      map['wrong_answers'] = Variable<int>(wrongAnswers.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskResultsCompanion(')
          ..write('id: $id, ')
          ..write('roundId: $roundId, ')
          ..write('taskId: $taskId, ')
          ..write('worldId: $worldId, ')
          ..write('taskType: $taskType, ')
          ..write('skillId: $skillId, ')
          ..write('difficulty: $difficulty, ')
          ..write('outcome: $outcome, ')
          ..write('hintsUsed: $hintsUsed, ')
          ..write('wrongAnswers: $wrongAnswers, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }
}

class $AttemptEventsTable extends AttemptEvents
    with TableInfo<$AttemptEventsTable, AttemptEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttemptEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _roundIdMeta = const VerificationMeta(
    'roundId',
  );
  @override
  late final GeneratedColumn<int> roundId = GeneratedColumn<int>(
    'round_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rounds (id)',
    ),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta(
    'correct',
  );
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _feedbackMeta = const VerificationMeta(
    'feedback',
  );
  @override
  late final GeneratedColumn<String> feedback = GeneratedColumn<String>(
    'feedback',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roundId,
    taskId,
    phase,
    correct,
    feedback,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attempt_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttemptEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('round_id')) {
      context.handle(
        _roundIdMeta,
        roundId.isAcceptableOrUnknown(data['round_id']!, _roundIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roundIdMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(
        _correctMeta,
        correct.isAcceptableOrUnknown(data['correct']!, _correctMeta),
      );
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('feedback')) {
      context.handle(
        _feedbackMeta,
        feedback.isAcceptableOrUnknown(data['feedback']!, _feedbackMeta),
      );
    } else if (isInserting) {
      context.missing(_feedbackMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttemptEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttemptEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      roundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}round_id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
      feedback: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feedback'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $AttemptEventsTable createAlias(String alias) {
    return $AttemptEventsTable(attachedDatabase, alias);
  }
}

class AttemptEvent extends DataClass implements Insertable<AttemptEvent> {
  final int id;
  final int roundId;
  final String taskId;
  final String phase;
  final bool correct;
  final String feedback;
  final DateTime at;
  const AttemptEvent({
    required this.id,
    required this.roundId,
    required this.taskId,
    required this.phase,
    required this.correct,
    required this.feedback,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['round_id'] = Variable<int>(roundId);
    map['task_id'] = Variable<String>(taskId);
    map['phase'] = Variable<String>(phase);
    map['correct'] = Variable<bool>(correct);
    map['feedback'] = Variable<String>(feedback);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  AttemptEventsCompanion toCompanion(bool nullToAbsent) {
    return AttemptEventsCompanion(
      id: Value(id),
      roundId: Value(roundId),
      taskId: Value(taskId),
      phase: Value(phase),
      correct: Value(correct),
      feedback: Value(feedback),
      at: Value(at),
    );
  }

  factory AttemptEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttemptEvent(
      id: serializer.fromJson<int>(json['id']),
      roundId: serializer.fromJson<int>(json['roundId']),
      taskId: serializer.fromJson<String>(json['taskId']),
      phase: serializer.fromJson<String>(json['phase']),
      correct: serializer.fromJson<bool>(json['correct']),
      feedback: serializer.fromJson<String>(json['feedback']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'roundId': serializer.toJson<int>(roundId),
      'taskId': serializer.toJson<String>(taskId),
      'phase': serializer.toJson<String>(phase),
      'correct': serializer.toJson<bool>(correct),
      'feedback': serializer.toJson<String>(feedback),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  AttemptEvent copyWith({
    int? id,
    int? roundId,
    String? taskId,
    String? phase,
    bool? correct,
    String? feedback,
    DateTime? at,
  }) => AttemptEvent(
    id: id ?? this.id,
    roundId: roundId ?? this.roundId,
    taskId: taskId ?? this.taskId,
    phase: phase ?? this.phase,
    correct: correct ?? this.correct,
    feedback: feedback ?? this.feedback,
    at: at ?? this.at,
  );
  AttemptEvent copyWithCompanion(AttemptEventsCompanion data) {
    return AttemptEvent(
      id: data.id.present ? data.id.value : this.id,
      roundId: data.roundId.present ? data.roundId.value : this.roundId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      phase: data.phase.present ? data.phase.value : this.phase,
      correct: data.correct.present ? data.correct.value : this.correct,
      feedback: data.feedback.present ? data.feedback.value : this.feedback,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttemptEvent(')
          ..write('id: $id, ')
          ..write('roundId: $roundId, ')
          ..write('taskId: $taskId, ')
          ..write('phase: $phase, ')
          ..write('correct: $correct, ')
          ..write('feedback: $feedback, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, roundId, taskId, phase, correct, feedback, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttemptEvent &&
          other.id == this.id &&
          other.roundId == this.roundId &&
          other.taskId == this.taskId &&
          other.phase == this.phase &&
          other.correct == this.correct &&
          other.feedback == this.feedback &&
          other.at == this.at);
}

class AttemptEventsCompanion extends UpdateCompanion<AttemptEvent> {
  final Value<int> id;
  final Value<int> roundId;
  final Value<String> taskId;
  final Value<String> phase;
  final Value<bool> correct;
  final Value<String> feedback;
  final Value<DateTime> at;
  const AttemptEventsCompanion({
    this.id = const Value.absent(),
    this.roundId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.phase = const Value.absent(),
    this.correct = const Value.absent(),
    this.feedback = const Value.absent(),
    this.at = const Value.absent(),
  });
  AttemptEventsCompanion.insert({
    this.id = const Value.absent(),
    required int roundId,
    required String taskId,
    required String phase,
    required bool correct,
    required String feedback,
    required DateTime at,
  }) : roundId = Value(roundId),
       taskId = Value(taskId),
       phase = Value(phase),
       correct = Value(correct),
       feedback = Value(feedback),
       at = Value(at);
  static Insertable<AttemptEvent> custom({
    Expression<int>? id,
    Expression<int>? roundId,
    Expression<String>? taskId,
    Expression<String>? phase,
    Expression<bool>? correct,
    Expression<String>? feedback,
    Expression<DateTime>? at,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roundId != null) 'round_id': roundId,
      if (taskId != null) 'task_id': taskId,
      if (phase != null) 'phase': phase,
      if (correct != null) 'correct': correct,
      if (feedback != null) 'feedback': feedback,
      if (at != null) 'at': at,
    });
  }

  AttemptEventsCompanion copyWith({
    Value<int>? id,
    Value<int>? roundId,
    Value<String>? taskId,
    Value<String>? phase,
    Value<bool>? correct,
    Value<String>? feedback,
    Value<DateTime>? at,
  }) {
    return AttemptEventsCompanion(
      id: id ?? this.id,
      roundId: roundId ?? this.roundId,
      taskId: taskId ?? this.taskId,
      phase: phase ?? this.phase,
      correct: correct ?? this.correct,
      feedback: feedback ?? this.feedback,
      at: at ?? this.at,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (roundId.present) {
      map['round_id'] = Variable<int>(roundId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (feedback.present) {
      map['feedback'] = Variable<String>(feedback.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttemptEventsCompanion(')
          ..write('id: $id, ')
          ..write('roundId: $roundId, ')
          ..write('taskId: $taskId, ')
          ..write('phase: $phase, ')
          ..write('correct: $correct, ')
          ..write('feedback: $feedback, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }
}

class $SkillLevelsTable extends SkillLevels
    with TableInfo<$SkillLevelsTable, SkillLevel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillLevelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES child_profiles (id)',
    ),
  );
  static const VerificationMeta _skillIdMeta = const VerificationMeta(
    'skillId',
  );
  @override
  late final GeneratedColumn<String> skillId = GeneratedColumn<String>(
    'skill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cleanStreakMeta = const VerificationMeta(
    'cleanStreak',
  );
  @override
  late final GeneratedColumn<int> cleanStreak = GeneratedColumn<int>(
    'clean_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _struggleStreakMeta = const VerificationMeta(
    'struggleStreak',
  );
  @override
  late final GeneratedColumn<int> struggleStreak = GeneratedColumn<int>(
    'struggle_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    skillId,
    level,
    cleanStreak,
    struggleStreak,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skill_levels';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkillLevel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('skill_id')) {
      context.handle(
        _skillIdMeta,
        skillId.isAcceptableOrUnknown(data['skill_id']!, _skillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_skillIdMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('clean_streak')) {
      context.handle(
        _cleanStreakMeta,
        cleanStreak.isAcceptableOrUnknown(
          data['clean_streak']!,
          _cleanStreakMeta,
        ),
      );
    }
    if (data.containsKey('struggle_streak')) {
      context.handle(
        _struggleStreakMeta,
        struggleStreak.isAcceptableOrUnknown(
          data['struggle_streak']!,
          _struggleStreakMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, skillId};
  @override
  SkillLevel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkillLevel(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      skillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_id'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      cleanStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}clean_streak'],
      )!,
      struggleStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}struggle_streak'],
      )!,
    );
  }

  @override
  $SkillLevelsTable createAlias(String alias) {
    return $SkillLevelsTable(attachedDatabase, alias);
  }
}

class SkillLevel extends DataClass implements Insertable<SkillLevel> {
  final int profileId;
  final String skillId;
  final int level;
  final int cleanStreak;
  final int struggleStreak;
  const SkillLevel({
    required this.profileId,
    required this.skillId,
    required this.level,
    required this.cleanStreak,
    required this.struggleStreak,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<int>(profileId);
    map['skill_id'] = Variable<String>(skillId);
    map['level'] = Variable<int>(level);
    map['clean_streak'] = Variable<int>(cleanStreak);
    map['struggle_streak'] = Variable<int>(struggleStreak);
    return map;
  }

  SkillLevelsCompanion toCompanion(bool nullToAbsent) {
    return SkillLevelsCompanion(
      profileId: Value(profileId),
      skillId: Value(skillId),
      level: Value(level),
      cleanStreak: Value(cleanStreak),
      struggleStreak: Value(struggleStreak),
    );
  }

  factory SkillLevel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillLevel(
      profileId: serializer.fromJson<int>(json['profileId']),
      skillId: serializer.fromJson<String>(json['skillId']),
      level: serializer.fromJson<int>(json['level']),
      cleanStreak: serializer.fromJson<int>(json['cleanStreak']),
      struggleStreak: serializer.fromJson<int>(json['struggleStreak']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<int>(profileId),
      'skillId': serializer.toJson<String>(skillId),
      'level': serializer.toJson<int>(level),
      'cleanStreak': serializer.toJson<int>(cleanStreak),
      'struggleStreak': serializer.toJson<int>(struggleStreak),
    };
  }

  SkillLevel copyWith({
    int? profileId,
    String? skillId,
    int? level,
    int? cleanStreak,
    int? struggleStreak,
  }) => SkillLevel(
    profileId: profileId ?? this.profileId,
    skillId: skillId ?? this.skillId,
    level: level ?? this.level,
    cleanStreak: cleanStreak ?? this.cleanStreak,
    struggleStreak: struggleStreak ?? this.struggleStreak,
  );
  SkillLevel copyWithCompanion(SkillLevelsCompanion data) {
    return SkillLevel(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      skillId: data.skillId.present ? data.skillId.value : this.skillId,
      level: data.level.present ? data.level.value : this.level,
      cleanStreak: data.cleanStreak.present
          ? data.cleanStreak.value
          : this.cleanStreak,
      struggleStreak: data.struggleStreak.present
          ? data.struggleStreak.value
          : this.struggleStreak,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevel(')
          ..write('profileId: $profileId, ')
          ..write('skillId: $skillId, ')
          ..write('level: $level, ')
          ..write('cleanStreak: $cleanStreak, ')
          ..write('struggleStreak: $struggleStreak')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(profileId, skillId, level, cleanStreak, struggleStreak);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkillLevel &&
          other.profileId == this.profileId &&
          other.skillId == this.skillId &&
          other.level == this.level &&
          other.cleanStreak == this.cleanStreak &&
          other.struggleStreak == this.struggleStreak);
}

class SkillLevelsCompanion extends UpdateCompanion<SkillLevel> {
  final Value<int> profileId;
  final Value<String> skillId;
  final Value<int> level;
  final Value<int> cleanStreak;
  final Value<int> struggleStreak;
  final Value<int> rowid;
  const SkillLevelsCompanion({
    this.profileId = const Value.absent(),
    this.skillId = const Value.absent(),
    this.level = const Value.absent(),
    this.cleanStreak = const Value.absent(),
    this.struggleStreak = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkillLevelsCompanion.insert({
    required int profileId,
    required String skillId,
    required int level,
    this.cleanStreak = const Value.absent(),
    this.struggleStreak = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       skillId = Value(skillId),
       level = Value(level);
  static Insertable<SkillLevel> custom({
    Expression<int>? profileId,
    Expression<String>? skillId,
    Expression<int>? level,
    Expression<int>? cleanStreak,
    Expression<int>? struggleStreak,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (skillId != null) 'skill_id': skillId,
      if (level != null) 'level': level,
      if (cleanStreak != null) 'clean_streak': cleanStreak,
      if (struggleStreak != null) 'struggle_streak': struggleStreak,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SkillLevelsCompanion copyWith({
    Value<int>? profileId,
    Value<String>? skillId,
    Value<int>? level,
    Value<int>? cleanStreak,
    Value<int>? struggleStreak,
    Value<int>? rowid,
  }) {
    return SkillLevelsCompanion(
      profileId: profileId ?? this.profileId,
      skillId: skillId ?? this.skillId,
      level: level ?? this.level,
      cleanStreak: cleanStreak ?? this.cleanStreak,
      struggleStreak: struggleStreak ?? this.struggleStreak,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (skillId.present) {
      map['skill_id'] = Variable<String>(skillId.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (cleanStreak.present) {
      map['clean_streak'] = Variable<int>(cleanStreak.value);
    }
    if (struggleStreak.present) {
      map['struggle_streak'] = Variable<int>(struggleStreak.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevelsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('skillId: $skillId, ')
          ..write('level: $level, ')
          ..write('cleanStreak: $cleanStreak, ')
          ..write('struggleStreak: $struggleStreak, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RewardStatesTable extends RewardStates
    with TableInfo<$RewardStatesTable, RewardState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RewardStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES child_profiles (id)',
    ),
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<int> progress = GeneratedColumn<int>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _availableRewardsMeta = const VerificationMeta(
    'availableRewards',
  );
  @override
  late final GeneratedColumn<int> availableRewards = GeneratedColumn<int>(
    'available_rewards',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [profileId, progress, availableRewards];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reward_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<RewardState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('available_rewards')) {
      context.handle(
        _availableRewardsMeta,
        availableRewards.isAcceptableOrUnknown(
          data['available_rewards']!,
          _availableRewardsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId};
  @override
  RewardState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RewardState(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}progress'],
      )!,
      availableRewards: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}available_rewards'],
      )!,
    );
  }

  @override
  $RewardStatesTable createAlias(String alias) {
    return $RewardStatesTable(attachedDatabase, alias);
  }
}

class RewardState extends DataClass implements Insertable<RewardState> {
  final int profileId;
  final int progress;
  final int availableRewards;
  const RewardState({
    required this.profileId,
    required this.progress,
    required this.availableRewards,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<int>(profileId);
    map['progress'] = Variable<int>(progress);
    map['available_rewards'] = Variable<int>(availableRewards);
    return map;
  }

  RewardStatesCompanion toCompanion(bool nullToAbsent) {
    return RewardStatesCompanion(
      profileId: Value(profileId),
      progress: Value(progress),
      availableRewards: Value(availableRewards),
    );
  }

  factory RewardState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RewardState(
      profileId: serializer.fromJson<int>(json['profileId']),
      progress: serializer.fromJson<int>(json['progress']),
      availableRewards: serializer.fromJson<int>(json['availableRewards']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<int>(profileId),
      'progress': serializer.toJson<int>(progress),
      'availableRewards': serializer.toJson<int>(availableRewards),
    };
  }

  RewardState copyWith({
    int? profileId,
    int? progress,
    int? availableRewards,
  }) => RewardState(
    profileId: profileId ?? this.profileId,
    progress: progress ?? this.progress,
    availableRewards: availableRewards ?? this.availableRewards,
  );
  RewardState copyWithCompanion(RewardStatesCompanion data) {
    return RewardState(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      progress: data.progress.present ? data.progress.value : this.progress,
      availableRewards: data.availableRewards.present
          ? data.availableRewards.value
          : this.availableRewards,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RewardState(')
          ..write('profileId: $profileId, ')
          ..write('progress: $progress, ')
          ..write('availableRewards: $availableRewards')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, progress, availableRewards);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RewardState &&
          other.profileId == this.profileId &&
          other.progress == this.progress &&
          other.availableRewards == this.availableRewards);
}

class RewardStatesCompanion extends UpdateCompanion<RewardState> {
  final Value<int> profileId;
  final Value<int> progress;
  final Value<int> availableRewards;
  const RewardStatesCompanion({
    this.profileId = const Value.absent(),
    this.progress = const Value.absent(),
    this.availableRewards = const Value.absent(),
  });
  RewardStatesCompanion.insert({
    this.profileId = const Value.absent(),
    this.progress = const Value.absent(),
    this.availableRewards = const Value.absent(),
  });
  static Insertable<RewardState> custom({
    Expression<int>? profileId,
    Expression<int>? progress,
    Expression<int>? availableRewards,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (progress != null) 'progress': progress,
      if (availableRewards != null) 'available_rewards': availableRewards,
    });
  }

  RewardStatesCompanion copyWith({
    Value<int>? profileId,
    Value<int>? progress,
    Value<int>? availableRewards,
  }) {
    return RewardStatesCompanion(
      profileId: profileId ?? this.profileId,
      progress: progress ?? this.progress,
      availableRewards: availableRewards ?? this.availableRewards,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (progress.present) {
      map['progress'] = Variable<int>(progress.value);
    }
    if (availableRewards.present) {
      map['available_rewards'] = Variable<int>(availableRewards.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RewardStatesCompanion(')
          ..write('profileId: $profileId, ')
          ..write('progress: $progress, ')
          ..write('availableRewards: $availableRewards')
          ..write(')'))
        .toString();
  }
}

class $VideosTable extends Videos with TableInfo<$VideosTable, Video> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, source, reference, active];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'videos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Video> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Video map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Video(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $VideosTable createAlias(String alias) {
    return $VideosTable(attachedDatabase, alias);
  }
}

class Video extends DataClass implements Insertable<Video> {
  final int id;
  final String title;
  final String source;

  /// YouTube-Video-ID oder lokaler Dateipfad.
  final String reference;
  final bool active;
  const Video({
    required this.id,
    required this.title,
    required this.source,
    required this.reference,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['source'] = Variable<String>(source);
    map['reference'] = Variable<String>(reference);
    map['active'] = Variable<bool>(active);
    return map;
  }

  VideosCompanion toCompanion(bool nullToAbsent) {
    return VideosCompanion(
      id: Value(id),
      title: Value(title),
      source: Value(source),
      reference: Value(reference),
      active: Value(active),
    );
  }

  factory Video.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Video(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      source: serializer.fromJson<String>(json['source']),
      reference: serializer.fromJson<String>(json['reference']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'source': serializer.toJson<String>(source),
      'reference': serializer.toJson<String>(reference),
      'active': serializer.toJson<bool>(active),
    };
  }

  Video copyWith({
    int? id,
    String? title,
    String? source,
    String? reference,
    bool? active,
  }) => Video(
    id: id ?? this.id,
    title: title ?? this.title,
    source: source ?? this.source,
    reference: reference ?? this.reference,
    active: active ?? this.active,
  );
  Video copyWithCompanion(VideosCompanion data) {
    return Video(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      source: data.source.present ? data.source.value : this.source,
      reference: data.reference.present ? data.reference.value : this.reference,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Video(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('source: $source, ')
          ..write('reference: $reference, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, source, reference, active);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Video &&
          other.id == this.id &&
          other.title == this.title &&
          other.source == this.source &&
          other.reference == this.reference &&
          other.active == this.active);
}

class VideosCompanion extends UpdateCompanion<Video> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> source;
  final Value<String> reference;
  final Value<bool> active;
  const VideosCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.source = const Value.absent(),
    this.reference = const Value.absent(),
    this.active = const Value.absent(),
  });
  VideosCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String source,
    required String reference,
    this.active = const Value.absent(),
  }) : title = Value(title),
       source = Value(source),
       reference = Value(reference);
  static Insertable<Video> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? source,
    Expression<String>? reference,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (source != null) 'source': source,
      if (reference != null) 'reference': reference,
      if (active != null) 'active': active,
    });
  }

  VideosCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? source,
    Value<String>? reference,
    Value<bool>? active,
  }) {
    return VideosCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      source: source ?? this.source,
      reference: reference ?? this.reference,
      active: active ?? this.active,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideosCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('source: $source, ')
          ..write('reference: $reference, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $RewardRedemptionsTable extends RewardRedemptions
    with TableInfo<$RewardRedemptionsTable, RewardRedemption> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RewardRedemptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES child_profiles (id)',
    ),
  );
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id)',
    ),
  );
  static const VerificationMeta _redeemedAtMeta = const VerificationMeta(
    'redeemedAt',
  );
  @override
  late final GeneratedColumn<DateTime> redeemedAt = GeneratedColumn<DateTime>(
    'redeemed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, profileId, videoId, redeemedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reward_redemptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RewardRedemption> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('redeemed_at')) {
      context.handle(
        _redeemedAtMeta,
        redeemedAt.isAcceptableOrUnknown(data['redeemed_at']!, _redeemedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_redeemedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RewardRedemption map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RewardRedemption(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      redeemedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}redeemed_at'],
      )!,
    );
  }

  @override
  $RewardRedemptionsTable createAlias(String alias) {
    return $RewardRedemptionsTable(attachedDatabase, alias);
  }
}

class RewardRedemption extends DataClass
    implements Insertable<RewardRedemption> {
  final int id;
  final int profileId;
  final int videoId;
  final DateTime redeemedAt;
  const RewardRedemption({
    required this.id,
    required this.profileId,
    required this.videoId,
    required this.redeemedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['video_id'] = Variable<int>(videoId);
    map['redeemed_at'] = Variable<DateTime>(redeemedAt);
    return map;
  }

  RewardRedemptionsCompanion toCompanion(bool nullToAbsent) {
    return RewardRedemptionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      videoId: Value(videoId),
      redeemedAt: Value(redeemedAt),
    );
  }

  factory RewardRedemption.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RewardRedemption(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      videoId: serializer.fromJson<int>(json['videoId']),
      redeemedAt: serializer.fromJson<DateTime>(json['redeemedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'videoId': serializer.toJson<int>(videoId),
      'redeemedAt': serializer.toJson<DateTime>(redeemedAt),
    };
  }

  RewardRedemption copyWith({
    int? id,
    int? profileId,
    int? videoId,
    DateTime? redeemedAt,
  }) => RewardRedemption(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    videoId: videoId ?? this.videoId,
    redeemedAt: redeemedAt ?? this.redeemedAt,
  );
  RewardRedemption copyWithCompanion(RewardRedemptionsCompanion data) {
    return RewardRedemption(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      redeemedAt: data.redeemedAt.present
          ? data.redeemedAt.value
          : this.redeemedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RewardRedemption(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('videoId: $videoId, ')
          ..write('redeemedAt: $redeemedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, profileId, videoId, redeemedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RewardRedemption &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.videoId == this.videoId &&
          other.redeemedAt == this.redeemedAt);
}

class RewardRedemptionsCompanion extends UpdateCompanion<RewardRedemption> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<int> videoId;
  final Value<DateTime> redeemedAt;
  const RewardRedemptionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.videoId = const Value.absent(),
    this.redeemedAt = const Value.absent(),
  });
  RewardRedemptionsCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    required int videoId,
    required DateTime redeemedAt,
  }) : profileId = Value(profileId),
       videoId = Value(videoId),
       redeemedAt = Value(redeemedAt);
  static Insertable<RewardRedemption> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<int>? videoId,
    Expression<DateTime>? redeemedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (videoId != null) 'video_id': videoId,
      if (redeemedAt != null) 'redeemed_at': redeemedAt,
    });
  }

  RewardRedemptionsCompanion copyWith({
    Value<int>? id,
    Value<int>? profileId,
    Value<int>? videoId,
    Value<DateTime>? redeemedAt,
  }) {
    return RewardRedemptionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      videoId: videoId ?? this.videoId,
      redeemedAt: redeemedAt ?? this.redeemedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (redeemedAt.present) {
      map['redeemed_at'] = Variable<DateTime>(redeemedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RewardRedemptionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('videoId: $videoId, ')
          ..write('redeemedAt: $redeemedAt')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) =>
      Setting(key: key ?? this.key, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChildProfilesTable childProfiles = $ChildProfilesTable(this);
  late final $RoundsTable rounds = $RoundsTable(this);
  late final $TaskResultsTable taskResults = $TaskResultsTable(this);
  late final $AttemptEventsTable attemptEvents = $AttemptEventsTable(this);
  late final $SkillLevelsTable skillLevels = $SkillLevelsTable(this);
  late final $RewardStatesTable rewardStates = $RewardStatesTable(this);
  late final $VideosTable videos = $VideosTable(this);
  late final $RewardRedemptionsTable rewardRedemptions =
      $RewardRedemptionsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    childProfiles,
    rounds,
    taskResults,
    attemptEvents,
    skillLevels,
    rewardStates,
    videos,
    rewardRedemptions,
    settings,
  ];
}

typedef $$ChildProfilesTableCreateCompanionBuilder =
    ChildProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> ageYears,
    });
typedef $$ChildProfilesTableUpdateCompanionBuilder =
    ChildProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> ageYears,
    });

final class $$ChildProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $ChildProfilesTable, ChildProfile> {
  $$ChildProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$RoundsTable, List<Round>> _roundsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rounds,
    aliasName: 'child_profiles__id__rounds__profile_id',
  );

  $$RoundsTableProcessedTableManager get roundsRefs {
    final manager = $$RoundsTableTableManager(
      $_db,
      $_db.rounds,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_roundsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SkillLevelsTable, List<SkillLevel>>
  _skillLevelsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.skillLevels,
    aliasName: 'child_profiles__id__skill_levels__profile_id',
  );

  $$SkillLevelsTableProcessedTableManager get skillLevelsRefs {
    final manager = $$SkillLevelsTableTableManager(
      $_db,
      $_db.skillLevels,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_skillLevelsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RewardStatesTable, List<RewardState>>
  _rewardStatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.rewardStates,
    aliasName: 'child_profiles__id__reward_states__profile_id',
  );

  $$RewardStatesTableProcessedTableManager get rewardStatesRefs {
    final manager = $$RewardStatesTableTableManager(
      $_db,
      $_db.rewardStates,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_rewardStatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RewardRedemptionsTable, List<RewardRedemption>>
  _rewardRedemptionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.rewardRedemptions,
        aliasName: 'child_profiles__id__reward_redemptions__profile_id',
      );

  $$RewardRedemptionsTableProcessedTableManager get rewardRedemptionsRefs {
    final manager = $$RewardRedemptionsTableTableManager(
      $_db,
      $_db.rewardRedemptions,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _rewardRedemptionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChildProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ChildProfilesTable> {
  $$ChildProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ageYears => $composableBuilder(
    column: $table.ageYears,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> roundsRefs(
    Expression<bool> Function($$RoundsTableFilterComposer f) f,
  ) {
    final $$RoundsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableFilterComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> skillLevelsRefs(
    Expression<bool> Function($$SkillLevelsTableFilterComposer f) f,
  ) {
    final $$SkillLevelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skillLevels,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillLevelsTableFilterComposer(
            $db: $db,
            $table: $db.skillLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> rewardStatesRefs(
    Expression<bool> Function($$RewardStatesTableFilterComposer f) f,
  ) {
    final $$RewardStatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rewardStates,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardStatesTableFilterComposer(
            $db: $db,
            $table: $db.rewardStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> rewardRedemptionsRefs(
    Expression<bool> Function($$RewardRedemptionsTableFilterComposer f) f,
  ) {
    final $$RewardRedemptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rewardRedemptions,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardRedemptionsTableFilterComposer(
            $db: $db,
            $table: $db.rewardRedemptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChildProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChildProfilesTable> {
  $$ChildProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ageYears => $composableBuilder(
    column: $table.ageYears,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChildProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChildProfilesTable> {
  $$ChildProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get ageYears =>
      $composableBuilder(column: $table.ageYears, builder: (column) => column);

  Expression<T> roundsRefs<T extends Object>(
    Expression<T> Function($$RoundsTableAnnotationComposer a) f,
  ) {
    final $$RoundsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableAnnotationComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> skillLevelsRefs<T extends Object>(
    Expression<T> Function($$SkillLevelsTableAnnotationComposer a) f,
  ) {
    final $$SkillLevelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skillLevels,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillLevelsTableAnnotationComposer(
            $db: $db,
            $table: $db.skillLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> rewardStatesRefs<T extends Object>(
    Expression<T> Function($$RewardStatesTableAnnotationComposer a) f,
  ) {
    final $$RewardStatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rewardStates,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardStatesTableAnnotationComposer(
            $db: $db,
            $table: $db.rewardStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> rewardRedemptionsRefs<T extends Object>(
    Expression<T> Function($$RewardRedemptionsTableAnnotationComposer a) f,
  ) {
    final $$RewardRedemptionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.rewardRedemptions,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RewardRedemptionsTableAnnotationComposer(
                $db: $db,
                $table: $db.rewardRedemptions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ChildProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChildProfilesTable,
          ChildProfile,
          $$ChildProfilesTableFilterComposer,
          $$ChildProfilesTableOrderingComposer,
          $$ChildProfilesTableAnnotationComposer,
          $$ChildProfilesTableCreateCompanionBuilder,
          $$ChildProfilesTableUpdateCompanionBuilder,
          (ChildProfile, $$ChildProfilesTableReferences),
          ChildProfile,
          PrefetchHooks Function({
            bool roundsRefs,
            bool skillLevelsRefs,
            bool rewardStatesRefs,
            bool rewardRedemptionsRefs,
          })
        > {
  $$ChildProfilesTableTableManager(_$AppDatabase db, $ChildProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChildProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChildProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChildProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> ageYears = const Value.absent(),
          }) => ChildProfilesCompanion(id: id, name: name, ageYears: ageYears),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> ageYears = const Value.absent(),
              }) => ChildProfilesCompanion.insert(
                id: id,
                name: name,
                ageYears: ageYears,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChildProfilesTable, ChildProfile>(table),
                  $$ChildProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                roundsRefs = false,
                skillLevelsRefs = false,
                rewardStatesRefs = false,
                rewardRedemptionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (roundsRefs) db.rounds,
                    if (skillLevelsRefs) db.skillLevels,
                    if (rewardStatesRefs) db.rewardStates,
                    if (rewardRedemptionsRefs) db.rewardRedemptions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (roundsRefs)
                        await $_getPrefetchedDataByColumns<
                          ChildProfile,
                          $ChildProfilesTable,
                          Round,
                          $RoundsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChildProfilesTableReferences
                              ._roundsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChildProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).roundsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (skillLevelsRefs)
                        await $_getPrefetchedDataByColumns<
                          ChildProfile,
                          $ChildProfilesTable,
                          SkillLevel,
                          $SkillLevelsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChildProfilesTableReferences
                              ._skillLevelsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChildProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).skillLevelsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (rewardStatesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChildProfile,
                          $ChildProfilesTable,
                          RewardState,
                          $RewardStatesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChildProfilesTableReferences
                              ._rewardStatesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChildProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).rewardStatesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (rewardRedemptionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ChildProfile,
                          $ChildProfilesTable,
                          RewardRedemption,
                          $RewardRedemptionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChildProfilesTableReferences
                              ._rewardRedemptionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChildProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).rewardRedemptionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChildProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChildProfilesTable,
      ChildProfile,
      $$ChildProfilesTableFilterComposer,
      $$ChildProfilesTableOrderingComposer,
      $$ChildProfilesTableAnnotationComposer,
      $$ChildProfilesTableCreateCompanionBuilder,
      $$ChildProfilesTableUpdateCompanionBuilder,
      (ChildProfile, $$ChildProfilesTableReferences),
      ChildProfile,
      PrefetchHooks Function({
        bool roundsRefs,
        bool skillLevelsRefs,
        bool rewardStatesRefs,
        bool rewardRedemptionsRefs,
      })
    >;
typedef $$RoundsTableCreateCompanionBuilder = RoundsCompanion Function({
  Value<int> id,
  required int profileId,
  required String worldId,
  required String status,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
});
typedef $$RoundsTableUpdateCompanionBuilder = RoundsCompanion Function({
  Value<int> id,
  Value<int> profileId,
  Value<String> worldId,
  Value<String> status,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
});

final class $$RoundsTableReferences
    extends BaseReferences<_$AppDatabase, $RoundsTable, Round> {
  $$RoundsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChildProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.childProfiles.createAlias('rounds__profile_id__child_profiles__id');

  $$ChildProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

    final manager = $$ChildProfilesTableTableManager(
      $_db,
      $_db.childProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TaskResultsTable, List<TaskResult>>
  _taskResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.taskResults,
    aliasName: 'rounds__id__task_results__round_id',
  );

  $$TaskResultsTableProcessedTableManager get taskResultsRefs {
    final manager = $$TaskResultsTableTableManager(
      $_db,
      $_db.taskResults,
    ).filter((f) => f.roundId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskResultsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AttemptEventsTable, List<AttemptEvent>>
  _attemptEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attemptEvents,
    aliasName: 'rounds__id__attempt_events__round_id',
  );

  $$AttemptEventsTableProcessedTableManager get attemptEventsRefs {
    final manager = $$AttemptEventsTableTableManager(
      $_db,
      $_db.attemptEvents,
    ).filter((f) => f.roundId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_attemptEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoundsTableFilterComposer
    extends Composer<_$AppDatabase, $RoundsTable> {
  $$RoundsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get worldId => $composableBuilder(
    column: $table.worldId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChildProfilesTableFilterComposer get profileId {
    final $$ChildProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableFilterComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> taskResultsRefs(
    Expression<bool> Function($$TaskResultsTableFilterComposer f) f,
  ) {
    final $$TaskResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskResults,
      getReferencedColumn: (t) => t.roundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskResultsTableFilterComposer(
            $db: $db,
            $table: $db.taskResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> attemptEventsRefs(
    Expression<bool> Function($$AttemptEventsTableFilterComposer f) f,
  ) {
    final $$AttemptEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attemptEvents,
      getReferencedColumn: (t) => t.roundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttemptEventsTableFilterComposer(
            $db: $db,
            $table: $db.attemptEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoundsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoundsTable> {
  $$RoundsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get worldId => $composableBuilder(
    column: $table.worldId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChildProfilesTableOrderingComposer get profileId {
    final $$ChildProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoundsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoundsTable> {
  $$RoundsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get worldId =>
      $composableBuilder(column: $table.worldId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  $$ChildProfilesTableAnnotationComposer get profileId {
    final $$ChildProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> taskResultsRefs<T extends Object>(
    Expression<T> Function($$TaskResultsTableAnnotationComposer a) f,
  ) {
    final $$TaskResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskResults,
      getReferencedColumn: (t) => t.roundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.taskResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> attemptEventsRefs<T extends Object>(
    Expression<T> Function($$AttemptEventsTableAnnotationComposer a) f,
  ) {
    final $$AttemptEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attemptEvents,
      getReferencedColumn: (t) => t.roundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttemptEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.attemptEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoundsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoundsTable,
          Round,
          $$RoundsTableFilterComposer,
          $$RoundsTableOrderingComposer,
          $$RoundsTableAnnotationComposer,
          $$RoundsTableCreateCompanionBuilder,
          $$RoundsTableUpdateCompanionBuilder,
          (Round, $$RoundsTableReferences),
          Round,
          PrefetchHooks Function({
            bool profileId,
            bool taskResultsRefs,
            bool attemptEventsRefs,
          })
        > {
  $$RoundsTableTableManager(_$AppDatabase db, $RoundsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoundsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoundsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoundsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<String> worldId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
              }) => RoundsCompanion(
                id: id,
                profileId: profileId,
                worldId: worldId,
                status: status,
                startedAt: startedAt,
                endedAt: endedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int profileId,
                required String worldId,
                required String status,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
              }) => RoundsCompanion.insert(
                id: id,
                profileId: profileId,
                worldId: worldId,
                status: status,
                startedAt: startedAt,
                endedAt: endedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoundsTable, Round>(table),
                  $$RoundsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profileId = false,
                taskResultsRefs = false,
                attemptEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (taskResultsRefs) db.taskResults,
                    if (attemptEventsRefs) db.attemptEvents,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$RoundsTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$RoundsTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (taskResultsRefs)
                        await $_getPrefetchedDataByColumns<
                          Round,
                          $RoundsTable,
                          TaskResult,
                          $TaskResultsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoundsTableReferences
                              ._taskResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoundsTableReferences(
                                db,
                                table,
                                p0,
                              ).taskResultsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'round_id',
                          typedResults: items,
                        ),
                      if (attemptEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Round,
                          $RoundsTable,
                          AttemptEvent,
                          $AttemptEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoundsTableReferences
                              ._attemptEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoundsTableReferences(
                                db,
                                table,
                                p0,
                              ).attemptEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'round_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoundsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoundsTable,
      Round,
      $$RoundsTableFilterComposer,
      $$RoundsTableOrderingComposer,
      $$RoundsTableAnnotationComposer,
      $$RoundsTableCreateCompanionBuilder,
      $$RoundsTableUpdateCompanionBuilder,
      (Round, $$RoundsTableReferences),
      Round,
      PrefetchHooks Function({
        bool profileId,
        bool taskResultsRefs,
        bool attemptEventsRefs,
      })
    >;
typedef $$TaskResultsTableCreateCompanionBuilder =
    TaskResultsCompanion Function({
      Value<int> id,
      required int roundId,
      required String taskId,
      required String worldId,
      required String taskType,
      required String skillId,
      required int difficulty,
      required String outcome,
      required int hintsUsed,
      required int wrongAnswers,
      required DateTime finishedAt,
    });
typedef $$TaskResultsTableUpdateCompanionBuilder =
    TaskResultsCompanion Function({
      Value<int> id,
      Value<int> roundId,
      Value<String> taskId,
      Value<String> worldId,
      Value<String> taskType,
      Value<String> skillId,
      Value<int> difficulty,
      Value<String> outcome,
      Value<int> hintsUsed,
      Value<int> wrongAnswers,
      Value<DateTime> finishedAt,
    });

final class $$TaskResultsTableReferences
    extends BaseReferences<_$AppDatabase, $TaskResultsTable, TaskResult> {
  $$TaskResultsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoundsTable _roundIdTable(_$AppDatabase db) =>
      db.rounds.createAlias('task_results__round_id__rounds__id');

  $$RoundsTableProcessedTableManager get roundId {
    final $_column = $_itemColumn<int>('round_id')!;

    final manager = $$RoundsTableTableManager(
      $_db,
      $_db.rounds,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roundIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TaskResultsTableFilterComposer
    extends Composer<_$AppDatabase, $TaskResultsTable> {
  $$TaskResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get worldId => $composableBuilder(
    column: $table.worldId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hintsUsed => $composableBuilder(
    column: $table.hintsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wrongAnswers => $composableBuilder(
    column: $table.wrongAnswers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RoundsTableFilterComposer get roundId {
    final $$RoundsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roundId,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableFilterComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskResultsTable> {
  $$TaskResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get worldId => $composableBuilder(
    column: $table.worldId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hintsUsed => $composableBuilder(
    column: $table.hintsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wrongAnswers => $composableBuilder(
    column: $table.wrongAnswers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoundsTableOrderingComposer get roundId {
    final $$RoundsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roundId,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableOrderingComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskResultsTable> {
  $$TaskResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<String> get worldId =>
      $composableBuilder(column: $table.worldId, builder: (column) => column);

  GeneratedColumn<String> get taskType =>
      $composableBuilder(column: $table.taskType, builder: (column) => column);

  GeneratedColumn<String> get skillId =>
      $composableBuilder(column: $table.skillId, builder: (column) => column);

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<int> get hintsUsed =>
      $composableBuilder(column: $table.hintsUsed, builder: (column) => column);

  GeneratedColumn<int> get wrongAnswers => $composableBuilder(
    column: $table.wrongAnswers,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  $$RoundsTableAnnotationComposer get roundId {
    final $$RoundsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roundId,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableAnnotationComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskResultsTable,
          TaskResult,
          $$TaskResultsTableFilterComposer,
          $$TaskResultsTableOrderingComposer,
          $$TaskResultsTableAnnotationComposer,
          $$TaskResultsTableCreateCompanionBuilder,
          $$TaskResultsTableUpdateCompanionBuilder,
          (TaskResult, $$TaskResultsTableReferences),
          TaskResult,
          PrefetchHooks Function({bool roundId})
        > {
  $$TaskResultsTableTableManager(_$AppDatabase db, $TaskResultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> roundId = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<String> worldId = const Value.absent(),
                Value<String> taskType = const Value.absent(),
                Value<String> skillId = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<String> outcome = const Value.absent(),
                Value<int> hintsUsed = const Value.absent(),
                Value<int> wrongAnswers = const Value.absent(),
                Value<DateTime> finishedAt = const Value.absent(),
              }) => TaskResultsCompanion(
                id: id,
                roundId: roundId,
                taskId: taskId,
                worldId: worldId,
                taskType: taskType,
                skillId: skillId,
                difficulty: difficulty,
                outcome: outcome,
                hintsUsed: hintsUsed,
                wrongAnswers: wrongAnswers,
                finishedAt: finishedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int roundId,
                required String taskId,
                required String worldId,
                required String taskType,
                required String skillId,
                required int difficulty,
                required String outcome,
                required int hintsUsed,
                required int wrongAnswers,
                required DateTime finishedAt,
              }) => TaskResultsCompanion.insert(
                id: id,
                roundId: roundId,
                taskId: taskId,
                worldId: worldId,
                taskType: taskType,
                skillId: skillId,
                difficulty: difficulty,
                outcome: outcome,
                hintsUsed: hintsUsed,
                wrongAnswers: wrongAnswers,
                finishedAt: finishedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TaskResultsTable, TaskResult>(table),
                  $$TaskResultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roundId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roundId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roundId,
                        referencedTable: $$TaskResultsTableReferences
                            ._roundIdTable(db),
                        referencedColumn: $$TaskResultsTableReferences
                            ._roundIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TaskResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskResultsTable,
      TaskResult,
      $$TaskResultsTableFilterComposer,
      $$TaskResultsTableOrderingComposer,
      $$TaskResultsTableAnnotationComposer,
      $$TaskResultsTableCreateCompanionBuilder,
      $$TaskResultsTableUpdateCompanionBuilder,
      (TaskResult, $$TaskResultsTableReferences),
      TaskResult,
      PrefetchHooks Function({bool roundId})
    >;
typedef $$AttemptEventsTableCreateCompanionBuilder =
    AttemptEventsCompanion Function({
      Value<int> id,
      required int roundId,
      required String taskId,
      required String phase,
      required bool correct,
      required String feedback,
      required DateTime at,
    });
typedef $$AttemptEventsTableUpdateCompanionBuilder =
    AttemptEventsCompanion Function({
      Value<int> id,
      Value<int> roundId,
      Value<String> taskId,
      Value<String> phase,
      Value<bool> correct,
      Value<String> feedback,
      Value<DateTime> at,
    });

final class $$AttemptEventsTableReferences
    extends BaseReferences<_$AppDatabase, $AttemptEventsTable, AttemptEvent> {
  $$AttemptEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoundsTable _roundIdTable(_$AppDatabase db) =>
      db.rounds.createAlias('attempt_events__round_id__rounds__id');

  $$RoundsTableProcessedTableManager get roundId {
    final $_column = $_itemColumn<int>('round_id')!;

    final manager = $$RoundsTableTableManager(
      $_db,
      $_db.rounds,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roundIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttemptEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AttemptEventsTable> {
  $$AttemptEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedback => $composableBuilder(
    column: $table.feedback,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  $$RoundsTableFilterComposer get roundId {
    final $$RoundsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roundId,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableFilterComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttemptEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttemptEventsTable> {
  $$AttemptEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedback => $composableBuilder(
    column: $table.feedback,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoundsTableOrderingComposer get roundId {
    final $$RoundsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roundId,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableOrderingComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttemptEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttemptEventsTable> {
  $$AttemptEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<String> get feedback =>
      $composableBuilder(column: $table.feedback, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  $$RoundsTableAnnotationComposer get roundId {
    final $$RoundsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roundId,
      referencedTable: $db.rounds,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoundsTableAnnotationComposer(
            $db: $db,
            $table: $db.rounds,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttemptEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttemptEventsTable,
          AttemptEvent,
          $$AttemptEventsTableFilterComposer,
          $$AttemptEventsTableOrderingComposer,
          $$AttemptEventsTableAnnotationComposer,
          $$AttemptEventsTableCreateCompanionBuilder,
          $$AttemptEventsTableUpdateCompanionBuilder,
          (AttemptEvent, $$AttemptEventsTableReferences),
          AttemptEvent,
          PrefetchHooks Function({bool roundId})
        > {
  $$AttemptEventsTableTableManager(_$AppDatabase db, $AttemptEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttemptEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttemptEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttemptEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> roundId = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<String> phase = const Value.absent(),
                Value<bool> correct = const Value.absent(),
                Value<String> feedback = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
              }) => AttemptEventsCompanion(
                id: id,
                roundId: roundId,
                taskId: taskId,
                phase: phase,
                correct: correct,
                feedback: feedback,
                at: at,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int roundId,
                required String taskId,
                required String phase,
                required bool correct,
                required String feedback,
                required DateTime at,
              }) => AttemptEventsCompanion.insert(
                id: id,
                roundId: roundId,
                taskId: taskId,
                phase: phase,
                correct: correct,
                feedback: feedback,
                at: at,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttemptEventsTable, AttemptEvent>(table),
                  $$AttemptEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roundId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roundId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roundId,
                        referencedTable: $$AttemptEventsTableReferences
                            ._roundIdTable(db),
                        referencedColumn: $$AttemptEventsTableReferences
                            ._roundIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AttemptEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttemptEventsTable,
      AttemptEvent,
      $$AttemptEventsTableFilterComposer,
      $$AttemptEventsTableOrderingComposer,
      $$AttemptEventsTableAnnotationComposer,
      $$AttemptEventsTableCreateCompanionBuilder,
      $$AttemptEventsTableUpdateCompanionBuilder,
      (AttemptEvent, $$AttemptEventsTableReferences),
      AttemptEvent,
      PrefetchHooks Function({bool roundId})
    >;
typedef $$SkillLevelsTableCreateCompanionBuilder =
    SkillLevelsCompanion Function({
      required int profileId,
      required String skillId,
      required int level,
      Value<int> cleanStreak,
      Value<int> struggleStreak,
      Value<int> rowid,
    });
typedef $$SkillLevelsTableUpdateCompanionBuilder =
    SkillLevelsCompanion Function({
      Value<int> profileId,
      Value<String> skillId,
      Value<int> level,
      Value<int> cleanStreak,
      Value<int> struggleStreak,
      Value<int> rowid,
    });

final class $$SkillLevelsTableReferences
    extends BaseReferences<_$AppDatabase, $SkillLevelsTable, SkillLevel> {
  $$SkillLevelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChildProfilesTable _profileIdTable(_$AppDatabase db) => db
      .childProfiles
      .createAlias('skill_levels__profile_id__child_profiles__id');

  $$ChildProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

    final manager = $$ChildProfilesTableTableManager(
      $_db,
      $_db.childProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SkillLevelsTableFilterComposer
    extends Composer<_$AppDatabase, $SkillLevelsTable> {
  $$SkillLevelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cleanStreak => $composableBuilder(
    column: $table.cleanStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get struggleStreak => $composableBuilder(
    column: $table.struggleStreak,
    builder: (column) => ColumnFilters(column),
  );

  $$ChildProfilesTableFilterComposer get profileId {
    final $$ChildProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableFilterComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillLevelsTableOrderingComposer
    extends Composer<_$AppDatabase, $SkillLevelsTable> {
  $$SkillLevelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cleanStreak => $composableBuilder(
    column: $table.cleanStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get struggleStreak => $composableBuilder(
    column: $table.struggleStreak,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChildProfilesTableOrderingComposer get profileId {
    final $$ChildProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillLevelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SkillLevelsTable> {
  $$SkillLevelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get skillId =>
      $composableBuilder(column: $table.skillId, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get cleanStreak => $composableBuilder(
    column: $table.cleanStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get struggleStreak => $composableBuilder(
    column: $table.struggleStreak,
    builder: (column) => column,
  );

  $$ChildProfilesTableAnnotationComposer get profileId {
    final $$ChildProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillLevelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SkillLevelsTable,
          SkillLevel,
          $$SkillLevelsTableFilterComposer,
          $$SkillLevelsTableOrderingComposer,
          $$SkillLevelsTableAnnotationComposer,
          $$SkillLevelsTableCreateCompanionBuilder,
          $$SkillLevelsTableUpdateCompanionBuilder,
          (SkillLevel, $$SkillLevelsTableReferences),
          SkillLevel,
          PrefetchHooks Function({bool profileId})
        > {
  $$SkillLevelsTableTableManager(_$AppDatabase db, $SkillLevelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillLevelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkillLevelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkillLevelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> profileId = const Value.absent(),
                Value<String> skillId = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> cleanStreak = const Value.absent(),
                Value<int> struggleStreak = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillLevelsCompanion(
                profileId: profileId,
                skillId: skillId,
                level: level,
                cleanStreak: cleanStreak,
                struggleStreak: struggleStreak,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int profileId,
                required String skillId,
                required int level,
                Value<int> cleanStreak = const Value.absent(),
                Value<int> struggleStreak = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillLevelsCompanion.insert(
                profileId: profileId,
                skillId: skillId,
                level: level,
                cleanStreak: cleanStreak,
                struggleStreak: struggleStreak,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SkillLevelsTable, SkillLevel>(table),
                  $$SkillLevelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$SkillLevelsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$SkillLevelsTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SkillLevelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SkillLevelsTable,
      SkillLevel,
      $$SkillLevelsTableFilterComposer,
      $$SkillLevelsTableOrderingComposer,
      $$SkillLevelsTableAnnotationComposer,
      $$SkillLevelsTableCreateCompanionBuilder,
      $$SkillLevelsTableUpdateCompanionBuilder,
      (SkillLevel, $$SkillLevelsTableReferences),
      SkillLevel,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$RewardStatesTableCreateCompanionBuilder =
    RewardStatesCompanion Function({
      Value<int> profileId,
      Value<int> progress,
      Value<int> availableRewards,
    });
typedef $$RewardStatesTableUpdateCompanionBuilder =
    RewardStatesCompanion Function({
      Value<int> profileId,
      Value<int> progress,
      Value<int> availableRewards,
    });

final class $$RewardStatesTableReferences
    extends BaseReferences<_$AppDatabase, $RewardStatesTable, RewardState> {
  $$RewardStatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChildProfilesTable _profileIdTable(_$AppDatabase db) => db
      .childProfiles
      .createAlias('reward_states__profile_id__child_profiles__id');

  $$ChildProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

    final manager = $$ChildProfilesTableTableManager(
      $_db,
      $_db.childProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RewardStatesTableFilterComposer
    extends Composer<_$AppDatabase, $RewardStatesTable> {
  $$RewardStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get availableRewards => $composableBuilder(
    column: $table.availableRewards,
    builder: (column) => ColumnFilters(column),
  );

  $$ChildProfilesTableFilterComposer get profileId {
    final $$ChildProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableFilterComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RewardStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $RewardStatesTable> {
  $$RewardStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get availableRewards => $composableBuilder(
    column: $table.availableRewards,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChildProfilesTableOrderingComposer get profileId {
    final $$ChildProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RewardStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RewardStatesTable> {
  $$RewardStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<int> get availableRewards => $composableBuilder(
    column: $table.availableRewards,
    builder: (column) => column,
  );

  $$ChildProfilesTableAnnotationComposer get profileId {
    final $$ChildProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RewardStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RewardStatesTable,
          RewardState,
          $$RewardStatesTableFilterComposer,
          $$RewardStatesTableOrderingComposer,
          $$RewardStatesTableAnnotationComposer,
          $$RewardStatesTableCreateCompanionBuilder,
          $$RewardStatesTableUpdateCompanionBuilder,
          (RewardState, $$RewardStatesTableReferences),
          RewardState,
          PrefetchHooks Function({bool profileId})
        > {
  $$RewardStatesTableTableManager(_$AppDatabase db, $RewardStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RewardStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RewardStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RewardStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> profileId = const Value.absent(),
                Value<int> progress = const Value.absent(),
                Value<int> availableRewards = const Value.absent(),
              }) => RewardStatesCompanion(
                profileId: profileId,
                progress: progress,
                availableRewards: availableRewards,
              ),
          createCompanionCallback:
              ({
                Value<int> profileId = const Value.absent(),
                Value<int> progress = const Value.absent(),
                Value<int> availableRewards = const Value.absent(),
              }) => RewardStatesCompanion.insert(
                profileId: profileId,
                progress: progress,
                availableRewards: availableRewards,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RewardStatesTable, RewardState>(table),
                  $$RewardStatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$RewardStatesTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$RewardStatesTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RewardStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RewardStatesTable,
      RewardState,
      $$RewardStatesTableFilterComposer,
      $$RewardStatesTableOrderingComposer,
      $$RewardStatesTableAnnotationComposer,
      $$RewardStatesTableCreateCompanionBuilder,
      $$RewardStatesTableUpdateCompanionBuilder,
      (RewardState, $$RewardStatesTableReferences),
      RewardState,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$VideosTableCreateCompanionBuilder = VideosCompanion Function({
  Value<int> id,
  required String title,
  required String source,
  required String reference,
  Value<bool> active,
});
typedef $$VideosTableUpdateCompanionBuilder = VideosCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> source,
  Value<String> reference,
  Value<bool> active,
});

final class $$VideosTableReferences
    extends BaseReferences<_$AppDatabase, $VideosTable, Video> {
  $$VideosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RewardRedemptionsTable, List<RewardRedemption>>
  _rewardRedemptionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.rewardRedemptions,
        aliasName: 'videos__id__reward_redemptions__video_id',
      );

  $$RewardRedemptionsTableProcessedTableManager get rewardRedemptionsRefs {
    final manager = $$RewardRedemptionsTableTableManager(
      $_db,
      $_db.rewardRedemptions,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _rewardRedemptionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VideosTableFilterComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> rewardRedemptionsRefs(
    Expression<bool> Function($$RewardRedemptionsTableFilterComposer f) f,
  ) {
    final $$RewardRedemptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rewardRedemptions,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardRedemptionsTableFilterComposer(
            $db: $db,
            $table: $db.rewardRedemptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideosTableOrderingComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VideosTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  Expression<T> rewardRedemptionsRefs<T extends Object>(
    Expression<T> Function($$RewardRedemptionsTableAnnotationComposer a) f,
  ) {
    final $$RewardRedemptionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.rewardRedemptions,
          getReferencedColumn: (t) => t.videoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RewardRedemptionsTableAnnotationComposer(
                $db: $db,
                $table: $db.rewardRedemptions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VideosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideosTable,
          Video,
          $$VideosTableFilterComposer,
          $$VideosTableOrderingComposer,
          $$VideosTableAnnotationComposer,
          $$VideosTableCreateCompanionBuilder,
          $$VideosTableUpdateCompanionBuilder,
          (Video, $$VideosTableReferences),
          Video,
          PrefetchHooks Function({bool rewardRedemptionsRefs})
        > {
  $$VideosTableTableManager(_$AppDatabase db, $VideosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => VideosCompanion(
                id: id,
                title: title,
                source: source,
                reference: reference,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String source,
                required String reference,
                Value<bool> active = const Value.absent(),
              }) => VideosCompanion.insert(
                id: id,
                title: title,
                source: source,
                reference: reference,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideosTable, Video>(table),
                  $$VideosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({rewardRedemptionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (rewardRedemptionsRefs) db.rewardRedemptions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (rewardRedemptionsRefs)
                    await $_getPrefetchedDataByColumns<
                      Video,
                      $VideosTable,
                      RewardRedemption,
                      $RewardRedemptionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$VideosTableReferences
                          ._rewardRedemptionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$VideosTableReferences(
                        db,
                        table,
                        p0,
                      ).rewardRedemptionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'video_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$VideosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideosTable,
      Video,
      $$VideosTableFilterComposer,
      $$VideosTableOrderingComposer,
      $$VideosTableAnnotationComposer,
      $$VideosTableCreateCompanionBuilder,
      $$VideosTableUpdateCompanionBuilder,
      (Video, $$VideosTableReferences),
      Video,
      PrefetchHooks Function({bool rewardRedemptionsRefs})
    >;
typedef $$RewardRedemptionsTableCreateCompanionBuilder =
    RewardRedemptionsCompanion Function({
      Value<int> id,
      required int profileId,
      required int videoId,
      required DateTime redeemedAt,
    });
typedef $$RewardRedemptionsTableUpdateCompanionBuilder =
    RewardRedemptionsCompanion Function({
      Value<int> id,
      Value<int> profileId,
      Value<int> videoId,
      Value<DateTime> redeemedAt,
    });

final class $$RewardRedemptionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RewardRedemptionsTable,
          RewardRedemption
        > {
  $$RewardRedemptionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ChildProfilesTable _profileIdTable(_$AppDatabase db) => db
      .childProfiles
      .createAlias('reward_redemptions__profile_id__child_profiles__id');

  $$ChildProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

    final manager = $$ChildProfilesTableTableManager(
      $_db,
      $_db.childProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('reward_redemptions__video_id__videos__id');

  $$VideosTableProcessedTableManager get videoId {
    final $_column = $_itemColumn<int>('video_id')!;

    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RewardRedemptionsTableFilterComposer
    extends Composer<_$AppDatabase, $RewardRedemptionsTable> {
  $$RewardRedemptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChildProfilesTableFilterComposer get profileId {
    final $$ChildProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableFilterComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RewardRedemptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RewardRedemptionsTable> {
  $$RewardRedemptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChildProfilesTableOrderingComposer get profileId {
    final $$ChildProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RewardRedemptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RewardRedemptionsTable> {
  $$RewardRedemptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => column,
  );

  $$ChildProfilesTableAnnotationComposer get profileId {
    final $$ChildProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.childProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChildProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.childProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RewardRedemptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RewardRedemptionsTable,
          RewardRedemption,
          $$RewardRedemptionsTableFilterComposer,
          $$RewardRedemptionsTableOrderingComposer,
          $$RewardRedemptionsTableAnnotationComposer,
          $$RewardRedemptionsTableCreateCompanionBuilder,
          $$RewardRedemptionsTableUpdateCompanionBuilder,
          (RewardRedemption, $$RewardRedemptionsTableReferences),
          RewardRedemption,
          PrefetchHooks Function({bool profileId, bool videoId})
        > {
  $$RewardRedemptionsTableTableManager(
    _$AppDatabase db,
    $RewardRedemptionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RewardRedemptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RewardRedemptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RewardRedemptionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> videoId = const Value.absent(),
                Value<DateTime> redeemedAt = const Value.absent(),
              }) => RewardRedemptionsCompanion(
                id: id,
                profileId: profileId,
                videoId: videoId,
                redeemedAt: redeemedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int profileId,
                required int videoId,
                required DateTime redeemedAt,
              }) => RewardRedemptionsCompanion.insert(
                id: id,
                profileId: profileId,
                videoId: videoId,
                redeemedAt: redeemedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RewardRedemptionsTable, RewardRedemption>(table),
                  $$RewardRedemptionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false, videoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$RewardRedemptionsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$RewardRedemptionsTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (videoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.videoId,
                        referencedTable: $$RewardRedemptionsTableReferences
                            ._videoIdTable(db),
                        referencedColumn: $$RewardRedemptionsTableReferences
                            ._videoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RewardRedemptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RewardRedemptionsTable,
      RewardRedemption,
      $$RewardRedemptionsTableFilterComposer,
      $$RewardRedemptionsTableOrderingComposer,
      $$RewardRedemptionsTableAnnotationComposer,
      $$RewardRedemptionsTableCreateCompanionBuilder,
      $$RewardRedemptionsTableUpdateCompanionBuilder,
      (RewardRedemption, $$RewardRedemptionsTableReferences),
      RewardRedemption,
      PrefetchHooks Function({bool profileId, bool videoId})
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, Setting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChildProfilesTableTableManager get childProfiles =>
      $$ChildProfilesTableTableManager(_db, _db.childProfiles);
  $$RoundsTableTableManager get rounds =>
      $$RoundsTableTableManager(_db, _db.rounds);
  $$TaskResultsTableTableManager get taskResults =>
      $$TaskResultsTableTableManager(_db, _db.taskResults);
  $$AttemptEventsTableTableManager get attemptEvents =>
      $$AttemptEventsTableTableManager(_db, _db.attemptEvents);
  $$SkillLevelsTableTableManager get skillLevels =>
      $$SkillLevelsTableTableManager(_db, _db.skillLevels);
  $$RewardStatesTableTableManager get rewardStates =>
      $$RewardStatesTableTableManager(_db, _db.rewardStates);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db, _db.videos);
  $$RewardRedemptionsTableTableManager get rewardRedemptions =>
      $$RewardRedemptionsTableTableManager(_db, _db.rewardRedemptions);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
