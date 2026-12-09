// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class Journeys extends Table with TableInfo<Journeys, Journey> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Journeys(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _startUtcMeta = const VerificationMeta(
    'startUtc',
  );
  late final GeneratedColumn<int> startUtc = GeneratedColumn<int>(
    'start_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _endUtcMeta = const VerificationMeta('endUtc');
  late final GeneratedColumn<int> endUtc = GeneratedColumn<int>(
    'end_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (end_utc IS NULL OR end_utc >= start_utc)',
  );
  static const VerificationMeta _startTimezoneIdMeta = const VerificationMeta(
    'startTimezoneId',
  );
  late final GeneratedColumn<String> startTimezoneId = GeneratedColumn<String>(
    'start_timezone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _endTimezoneIdMeta = const VerificationMeta(
    'endTimezoneId',
  );
  late final GeneratedColumn<String> endTimezoneId = GeneratedColumn<String>(
    'end_timezone_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (status IN (\'CANDIDATE\', \'RECORDING\', \'PAUSE_SUGGESTED\', \'PAUSED\', \'STOP_SUGGESTED\', \'COMPLETED\'))',
  );
  static const VerificationMeta _recordingProfileMeta = const VerificationMeta(
    'recordingProfile',
  );
  late final GeneratedColumn<String> recordingProfile = GeneratedColumn<String>(
    'recording_profile',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (recording_profile IN (\'POWER_SAVING\', \'BALANCED\', \'DETAILED\', \'CUSTOM\'))',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    startUtc,
    endUtc,
    startTimezoneId,
    endTimezoneId,
    status,
    recordingProfile,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journeys';
  @override
  VerificationContext validateIntegrity(
    Insertable<Journey> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('start_utc')) {
      context.handle(
        _startUtcMeta,
        startUtc.isAcceptableOrUnknown(data['start_utc']!, _startUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_startUtcMeta);
    }
    if (data.containsKey('end_utc')) {
      context.handle(
        _endUtcMeta,
        endUtc.isAcceptableOrUnknown(data['end_utc']!, _endUtcMeta),
      );
    }
    if (data.containsKey('start_timezone_id')) {
      context.handle(
        _startTimezoneIdMeta,
        startTimezoneId.isAcceptableOrUnknown(
          data['start_timezone_id']!,
          _startTimezoneIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startTimezoneIdMeta);
    }
    if (data.containsKey('end_timezone_id')) {
      context.handle(
        _endTimezoneIdMeta,
        endTimezoneId.isAcceptableOrUnknown(
          data['end_timezone_id']!,
          _endTimezoneIdMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('recording_profile')) {
      context.handle(
        _recordingProfileMeta,
        recordingProfile.isAcceptableOrUnknown(
          data['recording_profile']!,
          _recordingProfileMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordingProfileMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Journey map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Journey(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      startUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc'],
      )!,
      endUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc'],
      ),
      startTimezoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_timezone_id'],
      )!,
      endTimezoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_timezone_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      recordingProfile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recording_profile'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Journeys createAlias(String alias) {
    return Journeys(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class Journey extends DataClass implements Insertable<Journey> {
  final String id;
  final String title;
  final String? description;
  final int startUtc;
  final int? endUtc;
  final String startTimezoneId;
  final String? endTimezoneId;
  final String status;
  final String recordingProfile;
  final int createdAt;
  final int updatedAt;
  const Journey({
    required this.id,
    required this.title,
    this.description,
    required this.startUtc,
    this.endUtc,
    required this.startTimezoneId,
    this.endTimezoneId,
    required this.status,
    required this.recordingProfile,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['start_utc'] = Variable<int>(startUtc);
    if (!nullToAbsent || endUtc != null) {
      map['end_utc'] = Variable<int>(endUtc);
    }
    map['start_timezone_id'] = Variable<String>(startTimezoneId);
    if (!nullToAbsent || endTimezoneId != null) {
      map['end_timezone_id'] = Variable<String>(endTimezoneId);
    }
    map['status'] = Variable<String>(status);
    map['recording_profile'] = Variable<String>(recordingProfile);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  JourneysCompanion toCompanion(bool nullToAbsent) {
    return JourneysCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      startUtc: Value(startUtc),
      endUtc: endUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(endUtc),
      startTimezoneId: Value(startTimezoneId),
      endTimezoneId: endTimezoneId == null && nullToAbsent
          ? const Value.absent()
          : Value(endTimezoneId),
      status: Value(status),
      recordingProfile: Value(recordingProfile),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Journey.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Journey(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      startUtc: serializer.fromJson<int>(json['start_utc']),
      endUtc: serializer.fromJson<int?>(json['end_utc']),
      startTimezoneId: serializer.fromJson<String>(json['start_timezone_id']),
      endTimezoneId: serializer.fromJson<String?>(json['end_timezone_id']),
      status: serializer.fromJson<String>(json['status']),
      recordingProfile: serializer.fromJson<String>(json['recording_profile']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'start_utc': serializer.toJson<int>(startUtc),
      'end_utc': serializer.toJson<int?>(endUtc),
      'start_timezone_id': serializer.toJson<String>(startTimezoneId),
      'end_timezone_id': serializer.toJson<String?>(endTimezoneId),
      'status': serializer.toJson<String>(status),
      'recording_profile': serializer.toJson<String>(recordingProfile),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  Journey copyWith({
    String? id,
    String? title,
    Value<String?> description = const Value.absent(),
    int? startUtc,
    Value<int?> endUtc = const Value.absent(),
    String? startTimezoneId,
    Value<String?> endTimezoneId = const Value.absent(),
    String? status,
    String? recordingProfile,
    int? createdAt,
    int? updatedAt,
  }) => Journey(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    startUtc: startUtc ?? this.startUtc,
    endUtc: endUtc.present ? endUtc.value : this.endUtc,
    startTimezoneId: startTimezoneId ?? this.startTimezoneId,
    endTimezoneId: endTimezoneId.present
        ? endTimezoneId.value
        : this.endTimezoneId,
    status: status ?? this.status,
    recordingProfile: recordingProfile ?? this.recordingProfile,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Journey copyWithCompanion(JourneysCompanion data) {
    return Journey(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      startUtc: data.startUtc.present ? data.startUtc.value : this.startUtc,
      endUtc: data.endUtc.present ? data.endUtc.value : this.endUtc,
      startTimezoneId: data.startTimezoneId.present
          ? data.startTimezoneId.value
          : this.startTimezoneId,
      endTimezoneId: data.endTimezoneId.present
          ? data.endTimezoneId.value
          : this.endTimezoneId,
      status: data.status.present ? data.status.value : this.status,
      recordingProfile: data.recordingProfile.present
          ? data.recordingProfile.value
          : this.recordingProfile,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Journey(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('startUtc: $startUtc, ')
          ..write('endUtc: $endUtc, ')
          ..write('startTimezoneId: $startTimezoneId, ')
          ..write('endTimezoneId: $endTimezoneId, ')
          ..write('status: $status, ')
          ..write('recordingProfile: $recordingProfile, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    startUtc,
    endUtc,
    startTimezoneId,
    endTimezoneId,
    status,
    recordingProfile,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Journey &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.startUtc == this.startUtc &&
          other.endUtc == this.endUtc &&
          other.startTimezoneId == this.startTimezoneId &&
          other.endTimezoneId == this.endTimezoneId &&
          other.status == this.status &&
          other.recordingProfile == this.recordingProfile &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class JourneysCompanion extends UpdateCompanion<Journey> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<int> startUtc;
  final Value<int?> endUtc;
  final Value<String> startTimezoneId;
  final Value<String?> endTimezoneId;
  final Value<String> status;
  final Value<String> recordingProfile;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const JourneysCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.startUtc = const Value.absent(),
    this.endUtc = const Value.absent(),
    this.startTimezoneId = const Value.absent(),
    this.endTimezoneId = const Value.absent(),
    this.status = const Value.absent(),
    this.recordingProfile = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JourneysCompanion.insert({
    required String id,
    required String title,
    this.description = const Value.absent(),
    required int startUtc,
    this.endUtc = const Value.absent(),
    required String startTimezoneId,
    this.endTimezoneId = const Value.absent(),
    required String status,
    required String recordingProfile,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       startUtc = Value(startUtc),
       startTimezoneId = Value(startTimezoneId),
       status = Value(status),
       recordingProfile = Value(recordingProfile),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Journey> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? startUtc,
    Expression<int>? endUtc,
    Expression<String>? startTimezoneId,
    Expression<String>? endTimezoneId,
    Expression<String>? status,
    Expression<String>? recordingProfile,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (startUtc != null) 'start_utc': startUtc,
      if (endUtc != null) 'end_utc': endUtc,
      if (startTimezoneId != null) 'start_timezone_id': startTimezoneId,
      if (endTimezoneId != null) 'end_timezone_id': endTimezoneId,
      if (status != null) 'status': status,
      if (recordingProfile != null) 'recording_profile': recordingProfile,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JourneysCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? description,
    Value<int>? startUtc,
    Value<int?>? endUtc,
    Value<String>? startTimezoneId,
    Value<String?>? endTimezoneId,
    Value<String>? status,
    Value<String>? recordingProfile,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return JourneysCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      startUtc: startUtc ?? this.startUtc,
      endUtc: endUtc ?? this.endUtc,
      startTimezoneId: startTimezoneId ?? this.startTimezoneId,
      endTimezoneId: endTimezoneId ?? this.endTimezoneId,
      status: status ?? this.status,
      recordingProfile: recordingProfile ?? this.recordingProfile,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (startUtc.present) {
      map['start_utc'] = Variable<int>(startUtc.value);
    }
    if (endUtc.present) {
      map['end_utc'] = Variable<int>(endUtc.value);
    }
    if (startTimezoneId.present) {
      map['start_timezone_id'] = Variable<String>(startTimezoneId.value);
    }
    if (endTimezoneId.present) {
      map['end_timezone_id'] = Variable<String>(endTimezoneId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (recordingProfile.present) {
      map['recording_profile'] = Variable<String>(recordingProfile.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JourneysCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('startUtc: $startUtc, ')
          ..write('endUtc: $endUtc, ')
          ..write('startTimezoneId: $startTimezoneId, ')
          ..write('endTimezoneId: $endTimezoneId, ')
          ..write('status: $status, ')
          ..write('recordingProfile: $recordingProfile, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class GpsPoints extends Table with TableInfo<GpsPoints, GpsPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  GpsPoints(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  late final GeneratedColumn<String> journeyId = GeneratedColumn<String>(
    'journey_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES journeys(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _timestampUtcMeta = const VerificationMeta(
    'timestampUtc',
  );
  late final GeneratedColumn<int> timestampUtc = GeneratedColumn<int>(
    'timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (latitude BETWEEN -90 AND 90)',
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (longitude BETWEEN -180 AND 180)',
  );
  static const VerificationMeta _horizontalAccuracyMMeta =
      const VerificationMeta('horizontalAccuracyM');
  late final GeneratedColumn<double>
  horizontalAccuracyM = GeneratedColumn<double>(
    'horizontal_accuracy_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (horizontal_accuracy_m IS NULL OR horizontal_accuracy_m >= 0)',
  );
  static const VerificationMeta _altitudeMMeta = const VerificationMeta(
    'altitudeM',
  );
  late final GeneratedColumn<double> altitudeM = GeneratedColumn<double>(
    'altitude_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _verticalAccuracyMMeta = const VerificationMeta(
    'verticalAccuracyM',
  );
  late final GeneratedColumn<double> verticalAccuracyM =
      GeneratedColumn<double>(
        'vertical_accuracy_m',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        $customConstraints:
            'CHECK (vertical_accuracy_m IS NULL OR vertical_accuracy_m >= 0)',
      );
  static const VerificationMeta _speedMpsMeta = const VerificationMeta(
    'speedMps',
  );
  late final GeneratedColumn<double> speedMps = GeneratedColumn<double>(
    'speed_mps',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (speed_mps IS NULL OR speed_mps >= 0)',
  );
  static const VerificationMeta _courseDegreesMeta = const VerificationMeta(
    'courseDegrees',
  );
  late final GeneratedColumn<double> courseDegrees = GeneratedColumn<double>(
    'course_degrees',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (course_degrees IS NULL OR(course_degrees >= 0 AND course_degrees < 360))',
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (source IN (\'GNSS\', \'FUSED\', \'IMPORTED\', \'CORRECTED\'))',
  );
  static const VerificationMeta _isMockMeta = const VerificationMeta('isMock');
  late final GeneratedColumn<int> isMock = GeneratedColumn<int>(
    'is_mock',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (is_mock IS NULL OR is_mock IN (0, 1))',
  );
  static const VerificationMeta _recordingProfileMeta = const VerificationMeta(
    'recordingProfile',
  );
  late final GeneratedColumn<String> recordingProfile = GeneratedColumn<String>(
    'recording_profile',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (recording_profile IS NULL OR recording_profile IN (\'POWER_SAVING\', \'BALANCED\', \'DETAILED\', \'CUSTOM\'))',
  );
  static const VerificationMeta _qualityFlagsMeta = const VerificationMeta(
    'qualityFlags',
  );
  late final GeneratedColumn<int> qualityFlags = GeneratedColumn<int>(
    'quality_flags',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (quality_flags >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    timestampUtc,
    latitude,
    longitude,
    horizontalAccuracyM,
    altitudeM,
    verticalAccuracyM,
    speedMps,
    courseDegrees,
    source,
    isMock,
    recordingProfile,
    qualityFlags,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gps_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<GpsPoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_journeyIdMeta);
    }
    if (data.containsKey('timestamp_utc')) {
      context.handle(
        _timestampUtcMeta,
        timestampUtc.isAcceptableOrUnknown(
          data['timestamp_utc']!,
          _timestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampUtcMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('horizontal_accuracy_m')) {
      context.handle(
        _horizontalAccuracyMMeta,
        horizontalAccuracyM.isAcceptableOrUnknown(
          data['horizontal_accuracy_m']!,
          _horizontalAccuracyMMeta,
        ),
      );
    }
    if (data.containsKey('altitude_m')) {
      context.handle(
        _altitudeMMeta,
        altitudeM.isAcceptableOrUnknown(data['altitude_m']!, _altitudeMMeta),
      );
    }
    if (data.containsKey('vertical_accuracy_m')) {
      context.handle(
        _verticalAccuracyMMeta,
        verticalAccuracyM.isAcceptableOrUnknown(
          data['vertical_accuracy_m']!,
          _verticalAccuracyMMeta,
        ),
      );
    }
    if (data.containsKey('speed_mps')) {
      context.handle(
        _speedMpsMeta,
        speedMps.isAcceptableOrUnknown(data['speed_mps']!, _speedMpsMeta),
      );
    }
    if (data.containsKey('course_degrees')) {
      context.handle(
        _courseDegreesMeta,
        courseDegrees.isAcceptableOrUnknown(
          data['course_degrees']!,
          _courseDegreesMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('is_mock')) {
      context.handle(
        _isMockMeta,
        isMock.isAcceptableOrUnknown(data['is_mock']!, _isMockMeta),
      );
    }
    if (data.containsKey('recording_profile')) {
      context.handle(
        _recordingProfileMeta,
        recordingProfile.isAcceptableOrUnknown(
          data['recording_profile']!,
          _recordingProfileMeta,
        ),
      );
    }
    if (data.containsKey('quality_flags')) {
      context.handle(
        _qualityFlagsMeta,
        qualityFlags.isAcceptableOrUnknown(
          data['quality_flags']!,
          _qualityFlagsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GpsPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GpsPoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_id'],
      )!,
      timestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_utc'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      horizontalAccuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horizontal_accuracy_m'],
      ),
      altitudeM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude_m'],
      ),
      verticalAccuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vertical_accuracy_m'],
      ),
      speedMps: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed_mps'],
      ),
      courseDegrees: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}course_degrees'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      isMock: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_mock'],
      ),
      recordingProfile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recording_profile'],
      ),
      qualityFlags: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality_flags'],
      )!,
    );
  }

  @override
  GpsPoints createAlias(String alias) {
    return GpsPoints(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class GpsPoint extends DataClass implements Insertable<GpsPoint> {
  final String id;
  final String journeyId;
  final int timestampUtc;
  final double latitude;
  final double longitude;
  final double? horizontalAccuracyM;
  final double? altitudeM;
  final double? verticalAccuracyM;
  final double? speedMps;
  final double? courseDegrees;
  final String source;
  final int? isMock;
  final String? recordingProfile;
  final int qualityFlags;
  const GpsPoint({
    required this.id,
    required this.journeyId,
    required this.timestampUtc,
    required this.latitude,
    required this.longitude,
    this.horizontalAccuracyM,
    this.altitudeM,
    this.verticalAccuracyM,
    this.speedMps,
    this.courseDegrees,
    required this.source,
    this.isMock,
    this.recordingProfile,
    required this.qualityFlags,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['journey_id'] = Variable<String>(journeyId);
    map['timestamp_utc'] = Variable<int>(timestampUtc);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || horizontalAccuracyM != null) {
      map['horizontal_accuracy_m'] = Variable<double>(horizontalAccuracyM);
    }
    if (!nullToAbsent || altitudeM != null) {
      map['altitude_m'] = Variable<double>(altitudeM);
    }
    if (!nullToAbsent || verticalAccuracyM != null) {
      map['vertical_accuracy_m'] = Variable<double>(verticalAccuracyM);
    }
    if (!nullToAbsent || speedMps != null) {
      map['speed_mps'] = Variable<double>(speedMps);
    }
    if (!nullToAbsent || courseDegrees != null) {
      map['course_degrees'] = Variable<double>(courseDegrees);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || isMock != null) {
      map['is_mock'] = Variable<int>(isMock);
    }
    if (!nullToAbsent || recordingProfile != null) {
      map['recording_profile'] = Variable<String>(recordingProfile);
    }
    map['quality_flags'] = Variable<int>(qualityFlags);
    return map;
  }

  GpsPointsCompanion toCompanion(bool nullToAbsent) {
    return GpsPointsCompanion(
      id: Value(id),
      journeyId: Value(journeyId),
      timestampUtc: Value(timestampUtc),
      latitude: Value(latitude),
      longitude: Value(longitude),
      horizontalAccuracyM: horizontalAccuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(horizontalAccuracyM),
      altitudeM: altitudeM == null && nullToAbsent
          ? const Value.absent()
          : Value(altitudeM),
      verticalAccuracyM: verticalAccuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(verticalAccuracyM),
      speedMps: speedMps == null && nullToAbsent
          ? const Value.absent()
          : Value(speedMps),
      courseDegrees: courseDegrees == null && nullToAbsent
          ? const Value.absent()
          : Value(courseDegrees),
      source: Value(source),
      isMock: isMock == null && nullToAbsent
          ? const Value.absent()
          : Value(isMock),
      recordingProfile: recordingProfile == null && nullToAbsent
          ? const Value.absent()
          : Value(recordingProfile),
      qualityFlags: Value(qualityFlags),
    );
  }

  factory GpsPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GpsPoint(
      id: serializer.fromJson<String>(json['id']),
      journeyId: serializer.fromJson<String>(json['journey_id']),
      timestampUtc: serializer.fromJson<int>(json['timestamp_utc']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      horizontalAccuracyM: serializer.fromJson<double?>(
        json['horizontal_accuracy_m'],
      ),
      altitudeM: serializer.fromJson<double?>(json['altitude_m']),
      verticalAccuracyM: serializer.fromJson<double?>(
        json['vertical_accuracy_m'],
      ),
      speedMps: serializer.fromJson<double?>(json['speed_mps']),
      courseDegrees: serializer.fromJson<double?>(json['course_degrees']),
      source: serializer.fromJson<String>(json['source']),
      isMock: serializer.fromJson<int?>(json['is_mock']),
      recordingProfile: serializer.fromJson<String?>(json['recording_profile']),
      qualityFlags: serializer.fromJson<int>(json['quality_flags']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'journey_id': serializer.toJson<String>(journeyId),
      'timestamp_utc': serializer.toJson<int>(timestampUtc),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'horizontal_accuracy_m': serializer.toJson<double?>(horizontalAccuracyM),
      'altitude_m': serializer.toJson<double?>(altitudeM),
      'vertical_accuracy_m': serializer.toJson<double?>(verticalAccuracyM),
      'speed_mps': serializer.toJson<double?>(speedMps),
      'course_degrees': serializer.toJson<double?>(courseDegrees),
      'source': serializer.toJson<String>(source),
      'is_mock': serializer.toJson<int?>(isMock),
      'recording_profile': serializer.toJson<String?>(recordingProfile),
      'quality_flags': serializer.toJson<int>(qualityFlags),
    };
  }

  GpsPoint copyWith({
    String? id,
    String? journeyId,
    int? timestampUtc,
    double? latitude,
    double? longitude,
    Value<double?> horizontalAccuracyM = const Value.absent(),
    Value<double?> altitudeM = const Value.absent(),
    Value<double?> verticalAccuracyM = const Value.absent(),
    Value<double?> speedMps = const Value.absent(),
    Value<double?> courseDegrees = const Value.absent(),
    String? source,
    Value<int?> isMock = const Value.absent(),
    Value<String?> recordingProfile = const Value.absent(),
    int? qualityFlags,
  }) => GpsPoint(
    id: id ?? this.id,
    journeyId: journeyId ?? this.journeyId,
    timestampUtc: timestampUtc ?? this.timestampUtc,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    horizontalAccuracyM: horizontalAccuracyM.present
        ? horizontalAccuracyM.value
        : this.horizontalAccuracyM,
    altitudeM: altitudeM.present ? altitudeM.value : this.altitudeM,
    verticalAccuracyM: verticalAccuracyM.present
        ? verticalAccuracyM.value
        : this.verticalAccuracyM,
    speedMps: speedMps.present ? speedMps.value : this.speedMps,
    courseDegrees: courseDegrees.present
        ? courseDegrees.value
        : this.courseDegrees,
    source: source ?? this.source,
    isMock: isMock.present ? isMock.value : this.isMock,
    recordingProfile: recordingProfile.present
        ? recordingProfile.value
        : this.recordingProfile,
    qualityFlags: qualityFlags ?? this.qualityFlags,
  );
  GpsPoint copyWithCompanion(GpsPointsCompanion data) {
    return GpsPoint(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      timestampUtc: data.timestampUtc.present
          ? data.timestampUtc.value
          : this.timestampUtc,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      horizontalAccuracyM: data.horizontalAccuracyM.present
          ? data.horizontalAccuracyM.value
          : this.horizontalAccuracyM,
      altitudeM: data.altitudeM.present ? data.altitudeM.value : this.altitudeM,
      verticalAccuracyM: data.verticalAccuracyM.present
          ? data.verticalAccuracyM.value
          : this.verticalAccuracyM,
      speedMps: data.speedMps.present ? data.speedMps.value : this.speedMps,
      courseDegrees: data.courseDegrees.present
          ? data.courseDegrees.value
          : this.courseDegrees,
      source: data.source.present ? data.source.value : this.source,
      isMock: data.isMock.present ? data.isMock.value : this.isMock,
      recordingProfile: data.recordingProfile.present
          ? data.recordingProfile.value
          : this.recordingProfile,
      qualityFlags: data.qualityFlags.present
          ? data.qualityFlags.value
          : this.qualityFlags,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GpsPoint(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('timestampUtc: $timestampUtc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('horizontalAccuracyM: $horizontalAccuracyM, ')
          ..write('altitudeM: $altitudeM, ')
          ..write('verticalAccuracyM: $verticalAccuracyM, ')
          ..write('speedMps: $speedMps, ')
          ..write('courseDegrees: $courseDegrees, ')
          ..write('source: $source, ')
          ..write('isMock: $isMock, ')
          ..write('recordingProfile: $recordingProfile, ')
          ..write('qualityFlags: $qualityFlags')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journeyId,
    timestampUtc,
    latitude,
    longitude,
    horizontalAccuracyM,
    altitudeM,
    verticalAccuracyM,
    speedMps,
    courseDegrees,
    source,
    isMock,
    recordingProfile,
    qualityFlags,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GpsPoint &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.timestampUtc == this.timestampUtc &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.horizontalAccuracyM == this.horizontalAccuracyM &&
          other.altitudeM == this.altitudeM &&
          other.verticalAccuracyM == this.verticalAccuracyM &&
          other.speedMps == this.speedMps &&
          other.courseDegrees == this.courseDegrees &&
          other.source == this.source &&
          other.isMock == this.isMock &&
          other.recordingProfile == this.recordingProfile &&
          other.qualityFlags == this.qualityFlags);
}

class GpsPointsCompanion extends UpdateCompanion<GpsPoint> {
  final Value<String> id;
  final Value<String> journeyId;
  final Value<int> timestampUtc;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double?> horizontalAccuracyM;
  final Value<double?> altitudeM;
  final Value<double?> verticalAccuracyM;
  final Value<double?> speedMps;
  final Value<double?> courseDegrees;
  final Value<String> source;
  final Value<int?> isMock;
  final Value<String?> recordingProfile;
  final Value<int> qualityFlags;
  final Value<int> rowid;
  const GpsPointsCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.timestampUtc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.horizontalAccuracyM = const Value.absent(),
    this.altitudeM = const Value.absent(),
    this.verticalAccuracyM = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.courseDegrees = const Value.absent(),
    this.source = const Value.absent(),
    this.isMock = const Value.absent(),
    this.recordingProfile = const Value.absent(),
    this.qualityFlags = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GpsPointsCompanion.insert({
    required String id,
    required String journeyId,
    required int timestampUtc,
    required double latitude,
    required double longitude,
    this.horizontalAccuracyM = const Value.absent(),
    this.altitudeM = const Value.absent(),
    this.verticalAccuracyM = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.courseDegrees = const Value.absent(),
    required String source,
    this.isMock = const Value.absent(),
    this.recordingProfile = const Value.absent(),
    this.qualityFlags = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       journeyId = Value(journeyId),
       timestampUtc = Value(timestampUtc),
       latitude = Value(latitude),
       longitude = Value(longitude),
       source = Value(source);
  static Insertable<GpsPoint> custom({
    Expression<String>? id,
    Expression<String>? journeyId,
    Expression<int>? timestampUtc,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? horizontalAccuracyM,
    Expression<double>? altitudeM,
    Expression<double>? verticalAccuracyM,
    Expression<double>? speedMps,
    Expression<double>? courseDegrees,
    Expression<String>? source,
    Expression<int>? isMock,
    Expression<String>? recordingProfile,
    Expression<int>? qualityFlags,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (timestampUtc != null) 'timestamp_utc': timestampUtc,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (horizontalAccuracyM != null)
        'horizontal_accuracy_m': horizontalAccuracyM,
      if (altitudeM != null) 'altitude_m': altitudeM,
      if (verticalAccuracyM != null) 'vertical_accuracy_m': verticalAccuracyM,
      if (speedMps != null) 'speed_mps': speedMps,
      if (courseDegrees != null) 'course_degrees': courseDegrees,
      if (source != null) 'source': source,
      if (isMock != null) 'is_mock': isMock,
      if (recordingProfile != null) 'recording_profile': recordingProfile,
      if (qualityFlags != null) 'quality_flags': qualityFlags,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GpsPointsCompanion copyWith({
    Value<String>? id,
    Value<String>? journeyId,
    Value<int>? timestampUtc,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double?>? horizontalAccuracyM,
    Value<double?>? altitudeM,
    Value<double?>? verticalAccuracyM,
    Value<double?>? speedMps,
    Value<double?>? courseDegrees,
    Value<String>? source,
    Value<int?>? isMock,
    Value<String?>? recordingProfile,
    Value<int>? qualityFlags,
    Value<int>? rowid,
  }) {
    return GpsPointsCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      timestampUtc: timestampUtc ?? this.timestampUtc,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      horizontalAccuracyM: horizontalAccuracyM ?? this.horizontalAccuracyM,
      altitudeM: altitudeM ?? this.altitudeM,
      verticalAccuracyM: verticalAccuracyM ?? this.verticalAccuracyM,
      speedMps: speedMps ?? this.speedMps,
      courseDegrees: courseDegrees ?? this.courseDegrees,
      source: source ?? this.source,
      isMock: isMock ?? this.isMock,
      recordingProfile: recordingProfile ?? this.recordingProfile,
      qualityFlags: qualityFlags ?? this.qualityFlags,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<String>(journeyId.value);
    }
    if (timestampUtc.present) {
      map['timestamp_utc'] = Variable<int>(timestampUtc.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (horizontalAccuracyM.present) {
      map['horizontal_accuracy_m'] = Variable<double>(
        horizontalAccuracyM.value,
      );
    }
    if (altitudeM.present) {
      map['altitude_m'] = Variable<double>(altitudeM.value);
    }
    if (verticalAccuracyM.present) {
      map['vertical_accuracy_m'] = Variable<double>(verticalAccuracyM.value);
    }
    if (speedMps.present) {
      map['speed_mps'] = Variable<double>(speedMps.value);
    }
    if (courseDegrees.present) {
      map['course_degrees'] = Variable<double>(courseDegrees.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (isMock.present) {
      map['is_mock'] = Variable<int>(isMock.value);
    }
    if (recordingProfile.present) {
      map['recording_profile'] = Variable<String>(recordingProfile.value);
    }
    if (qualityFlags.present) {
      map['quality_flags'] = Variable<int>(qualityFlags.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GpsPointsCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('timestampUtc: $timestampUtc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('horizontalAccuracyM: $horizontalAccuracyM, ')
          ..write('altitudeM: $altitudeM, ')
          ..write('verticalAccuracyM: $verticalAccuracyM, ')
          ..write('speedMps: $speedMps, ')
          ..write('courseDegrees: $courseDegrees, ')
          ..write('source: $source, ')
          ..write('isMock: $isMock, ')
          ..write('recordingProfile: $recordingProfile, ')
          ..write('qualityFlags: $qualityFlags, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Photos extends Table with TableInfo<Photos, Photo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Photos(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  late final GeneratedColumn<String> journeyId = GeneratedColumn<String>(
    'journey_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES journeys(id)ON DELETE SET NULL',
  );
  static const VerificationMeta _externalAssetIdMeta = const VerificationMeta(
    'externalAssetId',
  );
  late final GeneratedColumn<String> externalAssetId = GeneratedColumn<String>(
    'external_asset_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _managedFilePathMeta = const VerificationMeta(
    'managedFilePath',
  );
  late final GeneratedColumn<String> managedFilePath = GeneratedColumn<String>(
    'managed_file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _widthPxMeta = const VerificationMeta(
    'widthPx',
  );
  late final GeneratedColumn<int> widthPx = GeneratedColumn<int>(
    'width_px',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (width_px IS NULL OR width_px > 0)',
  );
  static const VerificationMeta _heightPxMeta = const VerificationMeta(
    'heightPx',
  );
  late final GeneratedColumn<int> heightPx = GeneratedColumn<int>(
    'height_px',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (height_px IS NULL OR height_px > 0)',
  );
  static const VerificationMeta _orientationMeta = const VerificationMeta(
    'orientation',
  );
  late final GeneratedColumn<int> orientation = GeneratedColumn<int>(
    'orientation',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (orientation IS NULL OR orientation BETWEEN 1 AND 8)',
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (file_size_bytes IS NULL OR file_size_bytes >= 0)',
  );
  static const VerificationMeta _contentSha256Meta = const VerificationMeta(
    'contentSha256',
  );
  late final GeneratedColumn<String> contentSha256 = GeneratedColumn<String>(
    'content_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (content_sha256 IS NULL OR length(content_sha256) = 64)',
  );
  static const VerificationMeta _captureUtcMeta = const VerificationMeta(
    'captureUtc',
  );
  late final GeneratedColumn<int> captureUtc = GeneratedColumn<int>(
    'capture_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _captureUtcOffsetMinutesMeta =
      const VerificationMeta('captureUtcOffsetMinutes');
  late final GeneratedColumn<int> captureUtcOffsetMinutes =
      GeneratedColumn<int>(
        'capture_utc_offset_minutes',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        $customConstraints: 'CHECK (capture_utc_offset_minutes IS NULL OR capture_utc_offset_minutes BETWEEN -720 AND 840)',
      );
  static const VerificationMeta _exifLatitudeMeta = const VerificationMeta(
    'exifLatitude',
  );
  late final GeneratedColumn<double> exifLatitude = GeneratedColumn<double>(
    'exif_latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (exif_latitude IS NULL OR exif_latitude BETWEEN -90 AND 90)',
  );
  static const VerificationMeta _exifLongitudeMeta = const VerificationMeta(
    'exifLongitude',
  );
  late final GeneratedColumn<double> exifLongitude = GeneratedColumn<double>(
    'exif_longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (exif_longitude IS NULL OR exif_longitude BETWEEN -180 AND 180)',
  );
  static const VerificationMeta _exifAltitudeMMeta = const VerificationMeta(
    'exifAltitudeM',
  );
  late final GeneratedColumn<double> exifAltitudeM = GeneratedColumn<double>(
    'exif_altitude_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _matchedLatitudeMeta = const VerificationMeta(
    'matchedLatitude',
  );
  late final GeneratedColumn<double> matchedLatitude = GeneratedColumn<double>(
    'matched_latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (matched_latitude IS NULL OR matched_latitude BETWEEN -90 AND 90)',
  );
  static const VerificationMeta _matchedLongitudeMeta = const VerificationMeta(
    'matchedLongitude',
  );
  late final GeneratedColumn<double> matchedLongitude = GeneratedColumn<double>(
    'matched_longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (matched_longitude IS NULL OR matched_longitude BETWEEN -180 AND 180)',
  );
  static const VerificationMeta _locationSourceMeta = const VerificationMeta(
    'locationSource',
  );
  late final GeneratedColumn<String> locationSource = GeneratedColumn<String>(
    'location_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (location_source IN (\'EXIF\', \'GPS_INTERPOLATED\', \'TIME_ONLY\', \'USER_CONFIRMED\', \'NONE\'))',
  );
  static const VerificationMeta _locationConfidenceMeta =
      const VerificationMeta('locationConfidence');
  late final GeneratedColumn<double> locationConfidence =
      GeneratedColumn<double>(
        'location_confidence',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        $customConstraints: 'CHECK (location_confidence IS NULL OR location_confidence BETWEEN 0 AND 1)',
      );
  static const VerificationMeta _importedUtcMeta = const VerificationMeta(
    'importedUtc',
  );
  late final GeneratedColumn<int> importedUtc = GeneratedColumn<int>(
    'imported_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (metadata_json IS NULL OR json_valid(metadata_json))',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    externalAssetId,
    managedFilePath,
    thumbnailPath,
    mediaType,
    widthPx,
    heightPx,
    orientation,
    fileSizeBytes,
    contentSha256,
    captureUtc,
    captureUtcOffsetMinutes,
    exifLatitude,
    exifLongitude,
    exifAltitudeM,
    matchedLatitude,
    matchedLongitude,
    locationSource,
    locationConfidence,
    importedUtc,
    metadataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Photo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    }
    if (data.containsKey('external_asset_id')) {
      context.handle(
        _externalAssetIdMeta,
        externalAssetId.isAcceptableOrUnknown(
          data['external_asset_id']!,
          _externalAssetIdMeta,
        ),
      );
    }
    if (data.containsKey('managed_file_path')) {
      context.handle(
        _managedFilePathMeta,
        managedFilePath.isAcceptableOrUnknown(
          data['managed_file_path']!,
          _managedFilePathMeta,
        ),
      );
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('width_px')) {
      context.handle(
        _widthPxMeta,
        widthPx.isAcceptableOrUnknown(data['width_px']!, _widthPxMeta),
      );
    }
    if (data.containsKey('height_px')) {
      context.handle(
        _heightPxMeta,
        heightPx.isAcceptableOrUnknown(data['height_px']!, _heightPxMeta),
      );
    }
    if (data.containsKey('orientation')) {
      context.handle(
        _orientationMeta,
        orientation.isAcceptableOrUnknown(
          data['orientation']!,
          _orientationMeta,
        ),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('content_sha256')) {
      context.handle(
        _contentSha256Meta,
        contentSha256.isAcceptableOrUnknown(
          data['content_sha256']!,
          _contentSha256Meta,
        ),
      );
    }
    if (data.containsKey('capture_utc')) {
      context.handle(
        _captureUtcMeta,
        captureUtc.isAcceptableOrUnknown(data['capture_utc']!, _captureUtcMeta),
      );
    }
    if (data.containsKey('capture_utc_offset_minutes')) {
      context.handle(
        _captureUtcOffsetMinutesMeta,
        captureUtcOffsetMinutes.isAcceptableOrUnknown(
          data['capture_utc_offset_minutes']!,
          _captureUtcOffsetMinutesMeta,
        ),
      );
    }
    if (data.containsKey('exif_latitude')) {
      context.handle(
        _exifLatitudeMeta,
        exifLatitude.isAcceptableOrUnknown(
          data['exif_latitude']!,
          _exifLatitudeMeta,
        ),
      );
    }
    if (data.containsKey('exif_longitude')) {
      context.handle(
        _exifLongitudeMeta,
        exifLongitude.isAcceptableOrUnknown(
          data['exif_longitude']!,
          _exifLongitudeMeta,
        ),
      );
    }
    if (data.containsKey('exif_altitude_m')) {
      context.handle(
        _exifAltitudeMMeta,
        exifAltitudeM.isAcceptableOrUnknown(
          data['exif_altitude_m']!,
          _exifAltitudeMMeta,
        ),
      );
    }
    if (data.containsKey('matched_latitude')) {
      context.handle(
        _matchedLatitudeMeta,
        matchedLatitude.isAcceptableOrUnknown(
          data['matched_latitude']!,
          _matchedLatitudeMeta,
        ),
      );
    }
    if (data.containsKey('matched_longitude')) {
      context.handle(
        _matchedLongitudeMeta,
        matchedLongitude.isAcceptableOrUnknown(
          data['matched_longitude']!,
          _matchedLongitudeMeta,
        ),
      );
    }
    if (data.containsKey('location_source')) {
      context.handle(
        _locationSourceMeta,
        locationSource.isAcceptableOrUnknown(
          data['location_source']!,
          _locationSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_locationSourceMeta);
    }
    if (data.containsKey('location_confidence')) {
      context.handle(
        _locationConfidenceMeta,
        locationConfidence.isAcceptableOrUnknown(
          data['location_confidence']!,
          _locationConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('imported_utc')) {
      context.handle(
        _importedUtcMeta,
        importedUtc.isAcceptableOrUnknown(
          data['imported_utc']!,
          _importedUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedUtcMeta);
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Photo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Photo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_id'],
      ),
      externalAssetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_asset_id'],
      ),
      managedFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}managed_file_path'],
      ),
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      ),
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      widthPx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width_px'],
      ),
      heightPx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height_px'],
      ),
      orientation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orientation'],
      ),
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      ),
      contentSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_sha256'],
      ),
      captureUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capture_utc'],
      ),
      captureUtcOffsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capture_utc_offset_minutes'],
      ),
      exifLatitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exif_latitude'],
      ),
      exifLongitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exif_longitude'],
      ),
      exifAltitudeM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exif_altitude_m'],
      ),
      matchedLatitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}matched_latitude'],
      ),
      matchedLongitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}matched_longitude'],
      ),
      locationSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_source'],
      )!,
      locationConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}location_confidence'],
      ),
      importedUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_utc'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      ),
    );
  }

  @override
  Photos createAlias(String alias) {
    return Photos(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class Photo extends DataClass implements Insertable<Photo> {
  final String id;
  final String? journeyId;
  final String? externalAssetId;
  final String? managedFilePath;
  final String? thumbnailPath;
  final String mediaType;
  final int? widthPx;
  final int? heightPx;
  final int? orientation;
  final int? fileSizeBytes;
  final String? contentSha256;
  final int? captureUtc;
  final int? captureUtcOffsetMinutes;
  final double? exifLatitude;
  final double? exifLongitude;
  final double? exifAltitudeM;
  final double? matchedLatitude;
  final double? matchedLongitude;
  final String locationSource;
  final double? locationConfidence;
  final int importedUtc;
  final String? metadataJson;
  const Photo({
    required this.id,
    this.journeyId,
    this.externalAssetId,
    this.managedFilePath,
    this.thumbnailPath,
    required this.mediaType,
    this.widthPx,
    this.heightPx,
    this.orientation,
    this.fileSizeBytes,
    this.contentSha256,
    this.captureUtc,
    this.captureUtcOffsetMinutes,
    this.exifLatitude,
    this.exifLongitude,
    this.exifAltitudeM,
    this.matchedLatitude,
    this.matchedLongitude,
    required this.locationSource,
    this.locationConfidence,
    required this.importedUtc,
    this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || journeyId != null) {
      map['journey_id'] = Variable<String>(journeyId);
    }
    if (!nullToAbsent || externalAssetId != null) {
      map['external_asset_id'] = Variable<String>(externalAssetId);
    }
    if (!nullToAbsent || managedFilePath != null) {
      map['managed_file_path'] = Variable<String>(managedFilePath);
    }
    if (!nullToAbsent || thumbnailPath != null) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath);
    }
    map['media_type'] = Variable<String>(mediaType);
    if (!nullToAbsent || widthPx != null) {
      map['width_px'] = Variable<int>(widthPx);
    }
    if (!nullToAbsent || heightPx != null) {
      map['height_px'] = Variable<int>(heightPx);
    }
    if (!nullToAbsent || orientation != null) {
      map['orientation'] = Variable<int>(orientation);
    }
    if (!nullToAbsent || fileSizeBytes != null) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    }
    if (!nullToAbsent || contentSha256 != null) {
      map['content_sha256'] = Variable<String>(contentSha256);
    }
    if (!nullToAbsent || captureUtc != null) {
      map['capture_utc'] = Variable<int>(captureUtc);
    }
    if (!nullToAbsent || captureUtcOffsetMinutes != null) {
      map['capture_utc_offset_minutes'] = Variable<int>(
        captureUtcOffsetMinutes,
      );
    }
    if (!nullToAbsent || exifLatitude != null) {
      map['exif_latitude'] = Variable<double>(exifLatitude);
    }
    if (!nullToAbsent || exifLongitude != null) {
      map['exif_longitude'] = Variable<double>(exifLongitude);
    }
    if (!nullToAbsent || exifAltitudeM != null) {
      map['exif_altitude_m'] = Variable<double>(exifAltitudeM);
    }
    if (!nullToAbsent || matchedLatitude != null) {
      map['matched_latitude'] = Variable<double>(matchedLatitude);
    }
    if (!nullToAbsent || matchedLongitude != null) {
      map['matched_longitude'] = Variable<double>(matchedLongitude);
    }
    map['location_source'] = Variable<String>(locationSource);
    if (!nullToAbsent || locationConfidence != null) {
      map['location_confidence'] = Variable<double>(locationConfidence);
    }
    map['imported_utc'] = Variable<int>(importedUtc);
    if (!nullToAbsent || metadataJson != null) {
      map['metadata_json'] = Variable<String>(metadataJson);
    }
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      journeyId: journeyId == null && nullToAbsent
          ? const Value.absent()
          : Value(journeyId),
      externalAssetId: externalAssetId == null && nullToAbsent
          ? const Value.absent()
          : Value(externalAssetId),
      managedFilePath: managedFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(managedFilePath),
      thumbnailPath: thumbnailPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailPath),
      mediaType: Value(mediaType),
      widthPx: widthPx == null && nullToAbsent
          ? const Value.absent()
          : Value(widthPx),
      heightPx: heightPx == null && nullToAbsent
          ? const Value.absent()
          : Value(heightPx),
      orientation: orientation == null && nullToAbsent
          ? const Value.absent()
          : Value(orientation),
      fileSizeBytes: fileSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSizeBytes),
      contentSha256: contentSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(contentSha256),
      captureUtc: captureUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(captureUtc),
      captureUtcOffsetMinutes: captureUtcOffsetMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(captureUtcOffsetMinutes),
      exifLatitude: exifLatitude == null && nullToAbsent
          ? const Value.absent()
          : Value(exifLatitude),
      exifLongitude: exifLongitude == null && nullToAbsent
          ? const Value.absent()
          : Value(exifLongitude),
      exifAltitudeM: exifAltitudeM == null && nullToAbsent
          ? const Value.absent()
          : Value(exifAltitudeM),
      matchedLatitude: matchedLatitude == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedLatitude),
      matchedLongitude: matchedLongitude == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedLongitude),
      locationSource: Value(locationSource),
      locationConfidence: locationConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(locationConfidence),
      importedUtc: Value(importedUtc),
      metadataJson: metadataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metadataJson),
    );
  }

  factory Photo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Photo(
      id: serializer.fromJson<String>(json['id']),
      journeyId: serializer.fromJson<String?>(json['journey_id']),
      externalAssetId: serializer.fromJson<String?>(json['external_asset_id']),
      managedFilePath: serializer.fromJson<String?>(json['managed_file_path']),
      thumbnailPath: serializer.fromJson<String?>(json['thumbnail_path']),
      mediaType: serializer.fromJson<String>(json['media_type']),
      widthPx: serializer.fromJson<int?>(json['width_px']),
      heightPx: serializer.fromJson<int?>(json['height_px']),
      orientation: serializer.fromJson<int?>(json['orientation']),
      fileSizeBytes: serializer.fromJson<int?>(json['file_size_bytes']),
      contentSha256: serializer.fromJson<String?>(json['content_sha256']),
      captureUtc: serializer.fromJson<int?>(json['capture_utc']),
      captureUtcOffsetMinutes: serializer.fromJson<int?>(
        json['capture_utc_offset_minutes'],
      ),
      exifLatitude: serializer.fromJson<double?>(json['exif_latitude']),
      exifLongitude: serializer.fromJson<double?>(json['exif_longitude']),
      exifAltitudeM: serializer.fromJson<double?>(json['exif_altitude_m']),
      matchedLatitude: serializer.fromJson<double?>(json['matched_latitude']),
      matchedLongitude: serializer.fromJson<double?>(json['matched_longitude']),
      locationSource: serializer.fromJson<String>(json['location_source']),
      locationConfidence: serializer.fromJson<double?>(
        json['location_confidence'],
      ),
      importedUtc: serializer.fromJson<int>(json['imported_utc']),
      metadataJson: serializer.fromJson<String?>(json['metadata_json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'journey_id': serializer.toJson<String?>(journeyId),
      'external_asset_id': serializer.toJson<String?>(externalAssetId),
      'managed_file_path': serializer.toJson<String?>(managedFilePath),
      'thumbnail_path': serializer.toJson<String?>(thumbnailPath),
      'media_type': serializer.toJson<String>(mediaType),
      'width_px': serializer.toJson<int?>(widthPx),
      'height_px': serializer.toJson<int?>(heightPx),
      'orientation': serializer.toJson<int?>(orientation),
      'file_size_bytes': serializer.toJson<int?>(fileSizeBytes),
      'content_sha256': serializer.toJson<String?>(contentSha256),
      'capture_utc': serializer.toJson<int?>(captureUtc),
      'capture_utc_offset_minutes': serializer.toJson<int?>(
        captureUtcOffsetMinutes,
      ),
      'exif_latitude': serializer.toJson<double?>(exifLatitude),
      'exif_longitude': serializer.toJson<double?>(exifLongitude),
      'exif_altitude_m': serializer.toJson<double?>(exifAltitudeM),
      'matched_latitude': serializer.toJson<double?>(matchedLatitude),
      'matched_longitude': serializer.toJson<double?>(matchedLongitude),
      'location_source': serializer.toJson<String>(locationSource),
      'location_confidence': serializer.toJson<double?>(locationConfidence),
      'imported_utc': serializer.toJson<int>(importedUtc),
      'metadata_json': serializer.toJson<String?>(metadataJson),
    };
  }

  Photo copyWith({
    String? id,
    Value<String?> journeyId = const Value.absent(),
    Value<String?> externalAssetId = const Value.absent(),
    Value<String?> managedFilePath = const Value.absent(),
    Value<String?> thumbnailPath = const Value.absent(),
    String? mediaType,
    Value<int?> widthPx = const Value.absent(),
    Value<int?> heightPx = const Value.absent(),
    Value<int?> orientation = const Value.absent(),
    Value<int?> fileSizeBytes = const Value.absent(),
    Value<String?> contentSha256 = const Value.absent(),
    Value<int?> captureUtc = const Value.absent(),
    Value<int?> captureUtcOffsetMinutes = const Value.absent(),
    Value<double?> exifLatitude = const Value.absent(),
    Value<double?> exifLongitude = const Value.absent(),
    Value<double?> exifAltitudeM = const Value.absent(),
    Value<double?> matchedLatitude = const Value.absent(),
    Value<double?> matchedLongitude = const Value.absent(),
    String? locationSource,
    Value<double?> locationConfidence = const Value.absent(),
    int? importedUtc,
    Value<String?> metadataJson = const Value.absent(),
  }) => Photo(
    id: id ?? this.id,
    journeyId: journeyId.present ? journeyId.value : this.journeyId,
    externalAssetId: externalAssetId.present
        ? externalAssetId.value
        : this.externalAssetId,
    managedFilePath: managedFilePath.present
        ? managedFilePath.value
        : this.managedFilePath,
    thumbnailPath: thumbnailPath.present
        ? thumbnailPath.value
        : this.thumbnailPath,
    mediaType: mediaType ?? this.mediaType,
    widthPx: widthPx.present ? widthPx.value : this.widthPx,
    heightPx: heightPx.present ? heightPx.value : this.heightPx,
    orientation: orientation.present ? orientation.value : this.orientation,
    fileSizeBytes: fileSizeBytes.present
        ? fileSizeBytes.value
        : this.fileSizeBytes,
    contentSha256: contentSha256.present
        ? contentSha256.value
        : this.contentSha256,
    captureUtc: captureUtc.present ? captureUtc.value : this.captureUtc,
    captureUtcOffsetMinutes: captureUtcOffsetMinutes.present
        ? captureUtcOffsetMinutes.value
        : this.captureUtcOffsetMinutes,
    exifLatitude: exifLatitude.present ? exifLatitude.value : this.exifLatitude,
    exifLongitude: exifLongitude.present
        ? exifLongitude.value
        : this.exifLongitude,
    exifAltitudeM: exifAltitudeM.present
        ? exifAltitudeM.value
        : this.exifAltitudeM,
    matchedLatitude: matchedLatitude.present
        ? matchedLatitude.value
        : this.matchedLatitude,
    matchedLongitude: matchedLongitude.present
        ? matchedLongitude.value
        : this.matchedLongitude,
    locationSource: locationSource ?? this.locationSource,
    locationConfidence: locationConfidence.present
        ? locationConfidence.value
        : this.locationConfidence,
    importedUtc: importedUtc ?? this.importedUtc,
    metadataJson: metadataJson.present ? metadataJson.value : this.metadataJson,
  );
  Photo copyWithCompanion(PhotosCompanion data) {
    return Photo(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      externalAssetId: data.externalAssetId.present
          ? data.externalAssetId.value
          : this.externalAssetId,
      managedFilePath: data.managedFilePath.present
          ? data.managedFilePath.value
          : this.managedFilePath,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      widthPx: data.widthPx.present ? data.widthPx.value : this.widthPx,
      heightPx: data.heightPx.present ? data.heightPx.value : this.heightPx,
      orientation: data.orientation.present
          ? data.orientation.value
          : this.orientation,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      contentSha256: data.contentSha256.present
          ? data.contentSha256.value
          : this.contentSha256,
      captureUtc: data.captureUtc.present
          ? data.captureUtc.value
          : this.captureUtc,
      captureUtcOffsetMinutes: data.captureUtcOffsetMinutes.present
          ? data.captureUtcOffsetMinutes.value
          : this.captureUtcOffsetMinutes,
      exifLatitude: data.exifLatitude.present
          ? data.exifLatitude.value
          : this.exifLatitude,
      exifLongitude: data.exifLongitude.present
          ? data.exifLongitude.value
          : this.exifLongitude,
      exifAltitudeM: data.exifAltitudeM.present
          ? data.exifAltitudeM.value
          : this.exifAltitudeM,
      matchedLatitude: data.matchedLatitude.present
          ? data.matchedLatitude.value
          : this.matchedLatitude,
      matchedLongitude: data.matchedLongitude.present
          ? data.matchedLongitude.value
          : this.matchedLongitude,
      locationSource: data.locationSource.present
          ? data.locationSource.value
          : this.locationSource,
      locationConfidence: data.locationConfidence.present
          ? data.locationConfidence.value
          : this.locationConfidence,
      importedUtc: data.importedUtc.present
          ? data.importedUtc.value
          : this.importedUtc,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Photo(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('externalAssetId: $externalAssetId, ')
          ..write('managedFilePath: $managedFilePath, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('widthPx: $widthPx, ')
          ..write('heightPx: $heightPx, ')
          ..write('orientation: $orientation, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('contentSha256: $contentSha256, ')
          ..write('captureUtc: $captureUtc, ')
          ..write('captureUtcOffsetMinutes: $captureUtcOffsetMinutes, ')
          ..write('exifLatitude: $exifLatitude, ')
          ..write('exifLongitude: $exifLongitude, ')
          ..write('exifAltitudeM: $exifAltitudeM, ')
          ..write('matchedLatitude: $matchedLatitude, ')
          ..write('matchedLongitude: $matchedLongitude, ')
          ..write('locationSource: $locationSource, ')
          ..write('locationConfidence: $locationConfidence, ')
          ..write('importedUtc: $importedUtc, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    journeyId,
    externalAssetId,
    managedFilePath,
    thumbnailPath,
    mediaType,
    widthPx,
    heightPx,
    orientation,
    fileSizeBytes,
    contentSha256,
    captureUtc,
    captureUtcOffsetMinutes,
    exifLatitude,
    exifLongitude,
    exifAltitudeM,
    matchedLatitude,
    matchedLongitude,
    locationSource,
    locationConfidence,
    importedUtc,
    metadataJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Photo &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.externalAssetId == this.externalAssetId &&
          other.managedFilePath == this.managedFilePath &&
          other.thumbnailPath == this.thumbnailPath &&
          other.mediaType == this.mediaType &&
          other.widthPx == this.widthPx &&
          other.heightPx == this.heightPx &&
          other.orientation == this.orientation &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.contentSha256 == this.contentSha256 &&
          other.captureUtc == this.captureUtc &&
          other.captureUtcOffsetMinutes == this.captureUtcOffsetMinutes &&
          other.exifLatitude == this.exifLatitude &&
          other.exifLongitude == this.exifLongitude &&
          other.exifAltitudeM == this.exifAltitudeM &&
          other.matchedLatitude == this.matchedLatitude &&
          other.matchedLongitude == this.matchedLongitude &&
          other.locationSource == this.locationSource &&
          other.locationConfidence == this.locationConfidence &&
          other.importedUtc == this.importedUtc &&
          other.metadataJson == this.metadataJson);
}

class PhotosCompanion extends UpdateCompanion<Photo> {
  final Value<String> id;
  final Value<String?> journeyId;
  final Value<String?> externalAssetId;
  final Value<String?> managedFilePath;
  final Value<String?> thumbnailPath;
  final Value<String> mediaType;
  final Value<int?> widthPx;
  final Value<int?> heightPx;
  final Value<int?> orientation;
  final Value<int?> fileSizeBytes;
  final Value<String?> contentSha256;
  final Value<int?> captureUtc;
  final Value<int?> captureUtcOffsetMinutes;
  final Value<double?> exifLatitude;
  final Value<double?> exifLongitude;
  final Value<double?> exifAltitudeM;
  final Value<double?> matchedLatitude;
  final Value<double?> matchedLongitude;
  final Value<String> locationSource;
  final Value<double?> locationConfidence;
  final Value<int> importedUtc;
  final Value<String?> metadataJson;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.externalAssetId = const Value.absent(),
    this.managedFilePath = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.widthPx = const Value.absent(),
    this.heightPx = const Value.absent(),
    this.orientation = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.contentSha256 = const Value.absent(),
    this.captureUtc = const Value.absent(),
    this.captureUtcOffsetMinutes = const Value.absent(),
    this.exifLatitude = const Value.absent(),
    this.exifLongitude = const Value.absent(),
    this.exifAltitudeM = const Value.absent(),
    this.matchedLatitude = const Value.absent(),
    this.matchedLongitude = const Value.absent(),
    this.locationSource = const Value.absent(),
    this.locationConfidence = const Value.absent(),
    this.importedUtc = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    this.journeyId = const Value.absent(),
    this.externalAssetId = const Value.absent(),
    this.managedFilePath = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    required String mediaType,
    this.widthPx = const Value.absent(),
    this.heightPx = const Value.absent(),
    this.orientation = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.contentSha256 = const Value.absent(),
    this.captureUtc = const Value.absent(),
    this.captureUtcOffsetMinutes = const Value.absent(),
    this.exifLatitude = const Value.absent(),
    this.exifLongitude = const Value.absent(),
    this.exifAltitudeM = const Value.absent(),
    this.matchedLatitude = const Value.absent(),
    this.matchedLongitude = const Value.absent(),
    required String locationSource,
    this.locationConfidence = const Value.absent(),
    required int importedUtc,
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mediaType = Value(mediaType),
       locationSource = Value(locationSource),
       importedUtc = Value(importedUtc);
  static Insertable<Photo> custom({
    Expression<String>? id,
    Expression<String>? journeyId,
    Expression<String>? externalAssetId,
    Expression<String>? managedFilePath,
    Expression<String>? thumbnailPath,
    Expression<String>? mediaType,
    Expression<int>? widthPx,
    Expression<int>? heightPx,
    Expression<int>? orientation,
    Expression<int>? fileSizeBytes,
    Expression<String>? contentSha256,
    Expression<int>? captureUtc,
    Expression<int>? captureUtcOffsetMinutes,
    Expression<double>? exifLatitude,
    Expression<double>? exifLongitude,
    Expression<double>? exifAltitudeM,
    Expression<double>? matchedLatitude,
    Expression<double>? matchedLongitude,
    Expression<String>? locationSource,
    Expression<double>? locationConfidence,
    Expression<int>? importedUtc,
    Expression<String>? metadataJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (externalAssetId != null) 'external_asset_id': externalAssetId,
      if (managedFilePath != null) 'managed_file_path': managedFilePath,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (mediaType != null) 'media_type': mediaType,
      if (widthPx != null) 'width_px': widthPx,
      if (heightPx != null) 'height_px': heightPx,
      if (orientation != null) 'orientation': orientation,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (contentSha256 != null) 'content_sha256': contentSha256,
      if (captureUtc != null) 'capture_utc': captureUtc,
      if (captureUtcOffsetMinutes != null)
        'capture_utc_offset_minutes': captureUtcOffsetMinutes,
      if (exifLatitude != null) 'exif_latitude': exifLatitude,
      if (exifLongitude != null) 'exif_longitude': exifLongitude,
      if (exifAltitudeM != null) 'exif_altitude_m': exifAltitudeM,
      if (matchedLatitude != null) 'matched_latitude': matchedLatitude,
      if (matchedLongitude != null) 'matched_longitude': matchedLongitude,
      if (locationSource != null) 'location_source': locationSource,
      if (locationConfidence != null) 'location_confidence': locationConfidence,
      if (importedUtc != null) 'imported_utc': importedUtc,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith({
    Value<String>? id,
    Value<String?>? journeyId,
    Value<String?>? externalAssetId,
    Value<String?>? managedFilePath,
    Value<String?>? thumbnailPath,
    Value<String>? mediaType,
    Value<int?>? widthPx,
    Value<int?>? heightPx,
    Value<int?>? orientation,
    Value<int?>? fileSizeBytes,
    Value<String?>? contentSha256,
    Value<int?>? captureUtc,
    Value<int?>? captureUtcOffsetMinutes,
    Value<double?>? exifLatitude,
    Value<double?>? exifLongitude,
    Value<double?>? exifAltitudeM,
    Value<double?>? matchedLatitude,
    Value<double?>? matchedLongitude,
    Value<String>? locationSource,
    Value<double?>? locationConfidence,
    Value<int>? importedUtc,
    Value<String?>? metadataJson,
    Value<int>? rowid,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      externalAssetId: externalAssetId ?? this.externalAssetId,
      managedFilePath: managedFilePath ?? this.managedFilePath,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      mediaType: mediaType ?? this.mediaType,
      widthPx: widthPx ?? this.widthPx,
      heightPx: heightPx ?? this.heightPx,
      orientation: orientation ?? this.orientation,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      contentSha256: contentSha256 ?? this.contentSha256,
      captureUtc: captureUtc ?? this.captureUtc,
      captureUtcOffsetMinutes:
          captureUtcOffsetMinutes ?? this.captureUtcOffsetMinutes,
      exifLatitude: exifLatitude ?? this.exifLatitude,
      exifLongitude: exifLongitude ?? this.exifLongitude,
      exifAltitudeM: exifAltitudeM ?? this.exifAltitudeM,
      matchedLatitude: matchedLatitude ?? this.matchedLatitude,
      matchedLongitude: matchedLongitude ?? this.matchedLongitude,
      locationSource: locationSource ?? this.locationSource,
      locationConfidence: locationConfidence ?? this.locationConfidence,
      importedUtc: importedUtc ?? this.importedUtc,
      metadataJson: metadataJson ?? this.metadataJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<String>(journeyId.value);
    }
    if (externalAssetId.present) {
      map['external_asset_id'] = Variable<String>(externalAssetId.value);
    }
    if (managedFilePath.present) {
      map['managed_file_path'] = Variable<String>(managedFilePath.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (widthPx.present) {
      map['width_px'] = Variable<int>(widthPx.value);
    }
    if (heightPx.present) {
      map['height_px'] = Variable<int>(heightPx.value);
    }
    if (orientation.present) {
      map['orientation'] = Variable<int>(orientation.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (contentSha256.present) {
      map['content_sha256'] = Variable<String>(contentSha256.value);
    }
    if (captureUtc.present) {
      map['capture_utc'] = Variable<int>(captureUtc.value);
    }
    if (captureUtcOffsetMinutes.present) {
      map['capture_utc_offset_minutes'] = Variable<int>(
        captureUtcOffsetMinutes.value,
      );
    }
    if (exifLatitude.present) {
      map['exif_latitude'] = Variable<double>(exifLatitude.value);
    }
    if (exifLongitude.present) {
      map['exif_longitude'] = Variable<double>(exifLongitude.value);
    }
    if (exifAltitudeM.present) {
      map['exif_altitude_m'] = Variable<double>(exifAltitudeM.value);
    }
    if (matchedLatitude.present) {
      map['matched_latitude'] = Variable<double>(matchedLatitude.value);
    }
    if (matchedLongitude.present) {
      map['matched_longitude'] = Variable<double>(matchedLongitude.value);
    }
    if (locationSource.present) {
      map['location_source'] = Variable<String>(locationSource.value);
    }
    if (locationConfidence.present) {
      map['location_confidence'] = Variable<double>(locationConfidence.value);
    }
    if (importedUtc.present) {
      map['imported_utc'] = Variable<int>(importedUtc.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('externalAssetId: $externalAssetId, ')
          ..write('managedFilePath: $managedFilePath, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('widthPx: $widthPx, ')
          ..write('heightPx: $heightPx, ')
          ..write('orientation: $orientation, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('contentSha256: $contentSha256, ')
          ..write('captureUtc: $captureUtc, ')
          ..write('captureUtcOffsetMinutes: $captureUtcOffsetMinutes, ')
          ..write('exifLatitude: $exifLatitude, ')
          ..write('exifLongitude: $exifLongitude, ')
          ..write('exifAltitudeM: $exifAltitudeM, ')
          ..write('matchedLatitude: $matchedLatitude, ')
          ..write('matchedLongitude: $matchedLongitude, ')
          ..write('locationSource: $locationSource, ')
          ..write('locationConfidence: $locationConfidence, ')
          ..write('importedUtc: $importedUtc, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class VoiceNotes extends Table with TableInfo<VoiceNotes, VoiceNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  VoiceNotes(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  late final GeneratedColumn<String> journeyId = GeneratedColumn<String>(
    'journey_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES journeys(id)ON DELETE SET NULL',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _audioFilePathMeta = const VerificationMeta(
    'audioFilePath',
  );
  late final GeneratedColumn<String> audioFilePath = GeneratedColumn<String>(
    'audio_file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _contentSha256Meta = const VerificationMeta(
    'contentSha256',
  );
  late final GeneratedColumn<String> contentSha256 = GeneratedColumn<String>(
    'content_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (content_sha256 IS NULL OR length(content_sha256) = 64)',
  );
  static const VerificationMeta _startUtcMeta = const VerificationMeta(
    'startUtc',
  );
  late final GeneratedColumn<int> startUtc = GeneratedColumn<int>(
    'start_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _endUtcMeta = const VerificationMeta('endUtc');
  late final GeneratedColumn<int> endUtc = GeneratedColumn<int>(
    'end_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (end_utc >= start_utc)',
  );
  static const VerificationMeta _utcOffsetMinutesMeta = const VerificationMeta(
    'utcOffsetMinutes',
  );
  late final GeneratedColumn<int> utcOffsetMinutes = GeneratedColumn<int>(
    'utc_offset_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (utc_offset_minutes IS NULL OR utc_offset_minutes BETWEEN -720 AND 840)',
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90)',
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180)',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (status IN (\'RECORDING\', \'RECORDED\', \'TRANSCRIBED\', \'TRANSCRIPTION_FAILED\'))',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    title,
    audioFilePath,
    mediaType,
    contentSha256,
    startUtc,
    endUtc,
    utcOffsetMinutes,
    latitude,
    longitude,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('audio_file_path')) {
      context.handle(
        _audioFilePathMeta,
        audioFilePath.isAcceptableOrUnknown(
          data['audio_file_path']!,
          _audioFilePathMeta,
        ),
      );
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('content_sha256')) {
      context.handle(
        _contentSha256Meta,
        contentSha256.isAcceptableOrUnknown(
          data['content_sha256']!,
          _contentSha256Meta,
        ),
      );
    }
    if (data.containsKey('start_utc')) {
      context.handle(
        _startUtcMeta,
        startUtc.isAcceptableOrUnknown(data['start_utc']!, _startUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_startUtcMeta);
    }
    if (data.containsKey('end_utc')) {
      context.handle(
        _endUtcMeta,
        endUtc.isAcceptableOrUnknown(data['end_utc']!, _endUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMeta);
    }
    if (data.containsKey('utc_offset_minutes')) {
      context.handle(
        _utcOffsetMinutesMeta,
        utcOffsetMinutes.isAcceptableOrUnknown(
          data['utc_offset_minutes']!,
          _utcOffsetMinutesMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      audioFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_file_path'],
      ),
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      contentSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_sha256'],
      ),
      startUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc'],
      )!,
      endUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc'],
      )!,
      utcOffsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}utc_offset_minutes'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  VoiceNotes createAlias(String alias) {
    return VoiceNotes(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class VoiceNote extends DataClass implements Insertable<VoiceNote> {
  final String id;
  final String? journeyId;
  final String? title;
  final String? audioFilePath;
  final String mediaType;
  final String? contentSha256;
  final int startUtc;
  final int endUtc;
  final int? utcOffsetMinutes;
  final double? latitude;
  final double? longitude;
  final String status;
  const VoiceNote({
    required this.id,
    this.journeyId,
    this.title,
    this.audioFilePath,
    required this.mediaType,
    this.contentSha256,
    required this.startUtc,
    required this.endUtc,
    this.utcOffsetMinutes,
    this.latitude,
    this.longitude,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || journeyId != null) {
      map['journey_id'] = Variable<String>(journeyId);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || audioFilePath != null) {
      map['audio_file_path'] = Variable<String>(audioFilePath);
    }
    map['media_type'] = Variable<String>(mediaType);
    if (!nullToAbsent || contentSha256 != null) {
      map['content_sha256'] = Variable<String>(contentSha256);
    }
    map['start_utc'] = Variable<int>(startUtc);
    map['end_utc'] = Variable<int>(endUtc);
    if (!nullToAbsent || utcOffsetMinutes != null) {
      map['utc_offset_minutes'] = Variable<int>(utcOffsetMinutes);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  VoiceNotesCompanion toCompanion(bool nullToAbsent) {
    return VoiceNotesCompanion(
      id: Value(id),
      journeyId: journeyId == null && nullToAbsent
          ? const Value.absent()
          : Value(journeyId),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      audioFilePath: audioFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioFilePath),
      mediaType: Value(mediaType),
      contentSha256: contentSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(contentSha256),
      startUtc: Value(startUtc),
      endUtc: Value(endUtc),
      utcOffsetMinutes: utcOffsetMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(utcOffsetMinutes),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      status: Value(status),
    );
  }

  factory VoiceNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceNote(
      id: serializer.fromJson<String>(json['id']),
      journeyId: serializer.fromJson<String?>(json['journey_id']),
      title: serializer.fromJson<String?>(json['title']),
      audioFilePath: serializer.fromJson<String?>(json['audio_file_path']),
      mediaType: serializer.fromJson<String>(json['media_type']),
      contentSha256: serializer.fromJson<String?>(json['content_sha256']),
      startUtc: serializer.fromJson<int>(json['start_utc']),
      endUtc: serializer.fromJson<int>(json['end_utc']),
      utcOffsetMinutes: serializer.fromJson<int?>(json['utc_offset_minutes']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'journey_id': serializer.toJson<String?>(journeyId),
      'title': serializer.toJson<String?>(title),
      'audio_file_path': serializer.toJson<String?>(audioFilePath),
      'media_type': serializer.toJson<String>(mediaType),
      'content_sha256': serializer.toJson<String?>(contentSha256),
      'start_utc': serializer.toJson<int>(startUtc),
      'end_utc': serializer.toJson<int>(endUtc),
      'utc_offset_minutes': serializer.toJson<int?>(utcOffsetMinutes),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'status': serializer.toJson<String>(status),
    };
  }

  VoiceNote copyWith({
    String? id,
    Value<String?> journeyId = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<String?> audioFilePath = const Value.absent(),
    String? mediaType,
    Value<String?> contentSha256 = const Value.absent(),
    int? startUtc,
    int? endUtc,
    Value<int?> utcOffsetMinutes = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? status,
  }) => VoiceNote(
    id: id ?? this.id,
    journeyId: journeyId.present ? journeyId.value : this.journeyId,
    title: title.present ? title.value : this.title,
    audioFilePath: audioFilePath.present
        ? audioFilePath.value
        : this.audioFilePath,
    mediaType: mediaType ?? this.mediaType,
    contentSha256: contentSha256.present
        ? contentSha256.value
        : this.contentSha256,
    startUtc: startUtc ?? this.startUtc,
    endUtc: endUtc ?? this.endUtc,
    utcOffsetMinutes: utcOffsetMinutes.present
        ? utcOffsetMinutes.value
        : this.utcOffsetMinutes,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    status: status ?? this.status,
  );
  VoiceNote copyWithCompanion(VoiceNotesCompanion data) {
    return VoiceNote(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      title: data.title.present ? data.title.value : this.title,
      audioFilePath: data.audioFilePath.present
          ? data.audioFilePath.value
          : this.audioFilePath,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      contentSha256: data.contentSha256.present
          ? data.contentSha256.value
          : this.contentSha256,
      startUtc: data.startUtc.present ? data.startUtc.value : this.startUtc,
      endUtc: data.endUtc.present ? data.endUtc.value : this.endUtc,
      utcOffsetMinutes: data.utcOffsetMinutes.present
          ? data.utcOffsetMinutes.value
          : this.utcOffsetMinutes,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceNote(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('title: $title, ')
          ..write('audioFilePath: $audioFilePath, ')
          ..write('mediaType: $mediaType, ')
          ..write('contentSha256: $contentSha256, ')
          ..write('startUtc: $startUtc, ')
          ..write('endUtc: $endUtc, ')
          ..write('utcOffsetMinutes: $utcOffsetMinutes, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journeyId,
    title,
    audioFilePath,
    mediaType,
    contentSha256,
    startUtc,
    endUtc,
    utcOffsetMinutes,
    latitude,
    longitude,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceNote &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.title == this.title &&
          other.audioFilePath == this.audioFilePath &&
          other.mediaType == this.mediaType &&
          other.contentSha256 == this.contentSha256 &&
          other.startUtc == this.startUtc &&
          other.endUtc == this.endUtc &&
          other.utcOffsetMinutes == this.utcOffsetMinutes &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.status == this.status);
}

class VoiceNotesCompanion extends UpdateCompanion<VoiceNote> {
  final Value<String> id;
  final Value<String?> journeyId;
  final Value<String?> title;
  final Value<String?> audioFilePath;
  final Value<String> mediaType;
  final Value<String?> contentSha256;
  final Value<int> startUtc;
  final Value<int> endUtc;
  final Value<int?> utcOffsetMinutes;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> status;
  final Value<int> rowid;
  const VoiceNotesCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.title = const Value.absent(),
    this.audioFilePath = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.contentSha256 = const Value.absent(),
    this.startUtc = const Value.absent(),
    this.endUtc = const Value.absent(),
    this.utcOffsetMinutes = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoiceNotesCompanion.insert({
    required String id,
    this.journeyId = const Value.absent(),
    this.title = const Value.absent(),
    this.audioFilePath = const Value.absent(),
    required String mediaType,
    this.contentSha256 = const Value.absent(),
    required int startUtc,
    required int endUtc,
    this.utcOffsetMinutes = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mediaType = Value(mediaType),
       startUtc = Value(startUtc),
       endUtc = Value(endUtc),
       status = Value(status);
  static Insertable<VoiceNote> custom({
    Expression<String>? id,
    Expression<String>? journeyId,
    Expression<String>? title,
    Expression<String>? audioFilePath,
    Expression<String>? mediaType,
    Expression<String>? contentSha256,
    Expression<int>? startUtc,
    Expression<int>? endUtc,
    Expression<int>? utcOffsetMinutes,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (title != null) 'title': title,
      if (audioFilePath != null) 'audio_file_path': audioFilePath,
      if (mediaType != null) 'media_type': mediaType,
      if (contentSha256 != null) 'content_sha256': contentSha256,
      if (startUtc != null) 'start_utc': startUtc,
      if (endUtc != null) 'end_utc': endUtc,
      if (utcOffsetMinutes != null) 'utc_offset_minutes': utcOffsetMinutes,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoiceNotesCompanion copyWith({
    Value<String>? id,
    Value<String?>? journeyId,
    Value<String?>? title,
    Value<String?>? audioFilePath,
    Value<String>? mediaType,
    Value<String?>? contentSha256,
    Value<int>? startUtc,
    Value<int>? endUtc,
    Value<int?>? utcOffsetMinutes,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return VoiceNotesCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      title: title ?? this.title,
      audioFilePath: audioFilePath ?? this.audioFilePath,
      mediaType: mediaType ?? this.mediaType,
      contentSha256: contentSha256 ?? this.contentSha256,
      startUtc: startUtc ?? this.startUtc,
      endUtc: endUtc ?? this.endUtc,
      utcOffsetMinutes: utcOffsetMinutes ?? this.utcOffsetMinutes,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<String>(journeyId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (audioFilePath.present) {
      map['audio_file_path'] = Variable<String>(audioFilePath.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (contentSha256.present) {
      map['content_sha256'] = Variable<String>(contentSha256.value);
    }
    if (startUtc.present) {
      map['start_utc'] = Variable<int>(startUtc.value);
    }
    if (endUtc.present) {
      map['end_utc'] = Variable<int>(endUtc.value);
    }
    if (utcOffsetMinutes.present) {
      map['utc_offset_minutes'] = Variable<int>(utcOffsetMinutes.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceNotesCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('title: $title, ')
          ..write('audioFilePath: $audioFilePath, ')
          ..write('mediaType: $mediaType, ')
          ..write('contentSha256: $contentSha256, ')
          ..write('startUtc: $startUtc, ')
          ..write('endUtc: $endUtc, ')
          ..write('utcOffsetMinutes: $utcOffsetMinutes, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Transcripts extends Table with TableInfo<Transcripts, Transcript> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Transcripts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _voiceNoteIdMeta = const VerificationMeta(
    'voiceNoteId',
  );
  late final GeneratedColumn<String> voiceNoteId = GeneratedColumn<String>(
    'voice_note_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES voice_notes(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (kind IN (\'ORIGINAL\', \'EDITED\', \'TRANSLATION\'))',
  );
  static const VerificationMeta _derivedFromIdMeta = const VerificationMeta(
    'derivedFromId',
  );
  late final GeneratedColumn<String> derivedFromId = GeneratedColumn<String>(
    'derived_from_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES transcripts(id)ON DELETE SET NULL',
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _text$Meta = const VerificationMeta('text\$');
  late final GeneratedColumn<String> text$ = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _segmentsJsonMeta = const VerificationMeta(
    'segmentsJson',
  );
  late final GeneratedColumn<String> segmentsJson = GeneratedColumn<String>(
    'segments_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (segments_json IS NULL OR json_valid(segments_json))',
  );
  static const VerificationMeta _modelIdMeta = const VerificationMeta(
    'modelId',
  );
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
    'model_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _modelRevisionMeta = const VerificationMeta(
    'modelRevision',
  );
  late final GeneratedColumn<String> modelRevision = GeneratedColumn<String>(
    'model_revision',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    voiceNoteId,
    kind,
    derivedFromId,
    language,
    text$,
    segmentsJson,
    modelId,
    modelRevision,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transcripts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transcript> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('voice_note_id')) {
      context.handle(
        _voiceNoteIdMeta,
        voiceNoteId.isAcceptableOrUnknown(
          data['voice_note_id']!,
          _voiceNoteIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_voiceNoteIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('derived_from_id')) {
      context.handle(
        _derivedFromIdMeta,
        derivedFromId.isAcceptableOrUnknown(
          data['derived_from_id']!,
          _derivedFromIdMeta,
        ),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _text$Meta,
        text$.isAcceptableOrUnknown(data['text']!, _text$Meta),
      );
    } else if (isInserting) {
      context.missing(_text$Meta);
    }
    if (data.containsKey('segments_json')) {
      context.handle(
        _segmentsJsonMeta,
        segmentsJson.isAcceptableOrUnknown(
          data['segments_json']!,
          _segmentsJsonMeta,
        ),
      );
    }
    if (data.containsKey('model_id')) {
      context.handle(
        _modelIdMeta,
        modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta),
      );
    }
    if (data.containsKey('model_revision')) {
      context.handle(
        _modelRevisionMeta,
        modelRevision.isAcceptableOrUnknown(
          data['model_revision']!,
          _modelRevisionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transcript map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transcript(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      voiceNoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voice_note_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      derivedFromId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}derived_from_id'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      text$: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      segmentsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segments_json'],
      ),
      modelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_id'],
      ),
      modelRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_revision'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  Transcripts createAlias(String alias) {
    return Transcripts(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class Transcript extends DataClass implements Insertable<Transcript> {
  final String id;
  final String voiceNoteId;
  final String kind;
  final String? derivedFromId;
  final String language;
  final String text$;
  final String? segmentsJson;
  final String? modelId;
  final String? modelRevision;
  final int createdAt;
  const Transcript({
    required this.id,
    required this.voiceNoteId,
    required this.kind,
    this.derivedFromId,
    required this.language,
    required this.text$,
    this.segmentsJson,
    this.modelId,
    this.modelRevision,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['voice_note_id'] = Variable<String>(voiceNoteId);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || derivedFromId != null) {
      map['derived_from_id'] = Variable<String>(derivedFromId);
    }
    map['language'] = Variable<String>(language);
    map['text'] = Variable<String>(text$);
    if (!nullToAbsent || segmentsJson != null) {
      map['segments_json'] = Variable<String>(segmentsJson);
    }
    if (!nullToAbsent || modelId != null) {
      map['model_id'] = Variable<String>(modelId);
    }
    if (!nullToAbsent || modelRevision != null) {
      map['model_revision'] = Variable<String>(modelRevision);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  TranscriptsCompanion toCompanion(bool nullToAbsent) {
    return TranscriptsCompanion(
      id: Value(id),
      voiceNoteId: Value(voiceNoteId),
      kind: Value(kind),
      derivedFromId: derivedFromId == null && nullToAbsent
          ? const Value.absent()
          : Value(derivedFromId),
      language: Value(language),
      text$: Value(text$),
      segmentsJson: segmentsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(segmentsJson),
      modelId: modelId == null && nullToAbsent
          ? const Value.absent()
          : Value(modelId),
      modelRevision: modelRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(modelRevision),
      createdAt: Value(createdAt),
    );
  }

  factory Transcript.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transcript(
      id: serializer.fromJson<String>(json['id']),
      voiceNoteId: serializer.fromJson<String>(json['voice_note_id']),
      kind: serializer.fromJson<String>(json['kind']),
      derivedFromId: serializer.fromJson<String?>(json['derived_from_id']),
      language: serializer.fromJson<String>(json['language']),
      text$: serializer.fromJson<String>(json['text']),
      segmentsJson: serializer.fromJson<String?>(json['segments_json']),
      modelId: serializer.fromJson<String?>(json['model_id']),
      modelRevision: serializer.fromJson<String?>(json['model_revision']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'voice_note_id': serializer.toJson<String>(voiceNoteId),
      'kind': serializer.toJson<String>(kind),
      'derived_from_id': serializer.toJson<String?>(derivedFromId),
      'language': serializer.toJson<String>(language),
      'text': serializer.toJson<String>(text$),
      'segments_json': serializer.toJson<String?>(segmentsJson),
      'model_id': serializer.toJson<String?>(modelId),
      'model_revision': serializer.toJson<String?>(modelRevision),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  Transcript copyWith({
    String? id,
    String? voiceNoteId,
    String? kind,
    Value<String?> derivedFromId = const Value.absent(),
    String? language,
    String? text$,
    Value<String?> segmentsJson = const Value.absent(),
    Value<String?> modelId = const Value.absent(),
    Value<String?> modelRevision = const Value.absent(),
    int? createdAt,
  }) => Transcript(
    id: id ?? this.id,
    voiceNoteId: voiceNoteId ?? this.voiceNoteId,
    kind: kind ?? this.kind,
    derivedFromId: derivedFromId.present
        ? derivedFromId.value
        : this.derivedFromId,
    language: language ?? this.language,
    text$: text$ ?? this.text$,
    segmentsJson: segmentsJson.present ? segmentsJson.value : this.segmentsJson,
    modelId: modelId.present ? modelId.value : this.modelId,
    modelRevision: modelRevision.present
        ? modelRevision.value
        : this.modelRevision,
    createdAt: createdAt ?? this.createdAt,
  );
  Transcript copyWithCompanion(TranscriptsCompanion data) {
    return Transcript(
      id: data.id.present ? data.id.value : this.id,
      voiceNoteId: data.voiceNoteId.present
          ? data.voiceNoteId.value
          : this.voiceNoteId,
      kind: data.kind.present ? data.kind.value : this.kind,
      derivedFromId: data.derivedFromId.present
          ? data.derivedFromId.value
          : this.derivedFromId,
      language: data.language.present ? data.language.value : this.language,
      text$: data.text$.present ? data.text$.value : this.text$,
      segmentsJson: data.segmentsJson.present
          ? data.segmentsJson.value
          : this.segmentsJson,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      modelRevision: data.modelRevision.present
          ? data.modelRevision.value
          : this.modelRevision,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transcript(')
          ..write('id: $id, ')
          ..write('voiceNoteId: $voiceNoteId, ')
          ..write('kind: $kind, ')
          ..write('derivedFromId: $derivedFromId, ')
          ..write('language: $language, ')
          ..write('text\$: ${text$}, ')
          ..write('segmentsJson: $segmentsJson, ')
          ..write('modelId: $modelId, ')
          ..write('modelRevision: $modelRevision, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    voiceNoteId,
    kind,
    derivedFromId,
    language,
    text$,
    segmentsJson,
    modelId,
    modelRevision,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transcript &&
          other.id == this.id &&
          other.voiceNoteId == this.voiceNoteId &&
          other.kind == this.kind &&
          other.derivedFromId == this.derivedFromId &&
          other.language == this.language &&
          other.text$ == this.text$ &&
          other.segmentsJson == this.segmentsJson &&
          other.modelId == this.modelId &&
          other.modelRevision == this.modelRevision &&
          other.createdAt == this.createdAt);
}

class TranscriptsCompanion extends UpdateCompanion<Transcript> {
  final Value<String> id;
  final Value<String> voiceNoteId;
  final Value<String> kind;
  final Value<String?> derivedFromId;
  final Value<String> language;
  final Value<String> text$;
  final Value<String?> segmentsJson;
  final Value<String?> modelId;
  final Value<String?> modelRevision;
  final Value<int> createdAt;
  final Value<int> rowid;
  const TranscriptsCompanion({
    this.id = const Value.absent(),
    this.voiceNoteId = const Value.absent(),
    this.kind = const Value.absent(),
    this.derivedFromId = const Value.absent(),
    this.language = const Value.absent(),
    this.text$ = const Value.absent(),
    this.segmentsJson = const Value.absent(),
    this.modelId = const Value.absent(),
    this.modelRevision = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TranscriptsCompanion.insert({
    required String id,
    required String voiceNoteId,
    required String kind,
    this.derivedFromId = const Value.absent(),
    required String language,
    required String text$,
    this.segmentsJson = const Value.absent(),
    this.modelId = const Value.absent(),
    this.modelRevision = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       voiceNoteId = Value(voiceNoteId),
       kind = Value(kind),
       language = Value(language),
       text$ = Value(text$),
       createdAt = Value(createdAt);
  static Insertable<Transcript> custom({
    Expression<String>? id,
    Expression<String>? voiceNoteId,
    Expression<String>? kind,
    Expression<String>? derivedFromId,
    Expression<String>? language,
    Expression<String>? text$,
    Expression<String>? segmentsJson,
    Expression<String>? modelId,
    Expression<String>? modelRevision,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voiceNoteId != null) 'voice_note_id': voiceNoteId,
      if (kind != null) 'kind': kind,
      if (derivedFromId != null) 'derived_from_id': derivedFromId,
      if (language != null) 'language': language,
      if (text$ != null) 'text': text$,
      if (segmentsJson != null) 'segments_json': segmentsJson,
      if (modelId != null) 'model_id': modelId,
      if (modelRevision != null) 'model_revision': modelRevision,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TranscriptsCompanion copyWith({
    Value<String>? id,
    Value<String>? voiceNoteId,
    Value<String>? kind,
    Value<String?>? derivedFromId,
    Value<String>? language,
    Value<String>? text$,
    Value<String?>? segmentsJson,
    Value<String?>? modelId,
    Value<String?>? modelRevision,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return TranscriptsCompanion(
      id: id ?? this.id,
      voiceNoteId: voiceNoteId ?? this.voiceNoteId,
      kind: kind ?? this.kind,
      derivedFromId: derivedFromId ?? this.derivedFromId,
      language: language ?? this.language,
      text$: text$ ?? this.text$,
      segmentsJson: segmentsJson ?? this.segmentsJson,
      modelId: modelId ?? this.modelId,
      modelRevision: modelRevision ?? this.modelRevision,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (voiceNoteId.present) {
      map['voice_note_id'] = Variable<String>(voiceNoteId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (derivedFromId.present) {
      map['derived_from_id'] = Variable<String>(derivedFromId.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (text$.present) {
      map['text'] = Variable<String>(text$.value);
    }
    if (segmentsJson.present) {
      map['segments_json'] = Variable<String>(segmentsJson.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (modelRevision.present) {
      map['model_revision'] = Variable<String>(modelRevision.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TranscriptsCompanion(')
          ..write('id: $id, ')
          ..write('voiceNoteId: $voiceNoteId, ')
          ..write('kind: $kind, ')
          ..write('derivedFromId: $derivedFromId, ')
          ..write('language: $language, ')
          ..write('text\$: ${text$}, ')
          ..write('segmentsJson: $segmentsJson, ')
          ..write('modelId: $modelId, ')
          ..write('modelRevision: $modelRevision, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class JournalEntries extends Table
    with TableInfo<JournalEntries, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  JournalEntries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  late final GeneratedColumn<String> journeyId = GeneratedColumn<String>(
    'journey_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES journeys(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _dateLocalMeta = const VerificationMeta(
    'dateLocal',
  );
  late final GeneratedColumn<String> dateLocal = GeneratedColumn<String>(
    'date_local',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (date_local IS NULL OR date_local GLOB \'[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]\')',
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (status IN (\'DRAFT\', \'REVIEWED\', \'FINAL\'))',
  );
  static const VerificationMeta _provenanceJsonMeta = const VerificationMeta(
    'provenanceJson',
  );
  late final GeneratedColumn<String> provenanceJson = GeneratedColumn<String>(
    'provenance_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (provenance_json IS NULL OR json_valid(provenance_json))',
  );
  static const VerificationMeta _modelIdMeta = const VerificationMeta(
    'modelId',
  );
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
    'model_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _modelRevisionMeta = const VerificationMeta(
    'modelRevision',
  );
  late final GeneratedColumn<String> modelRevision = GeneratedColumn<String>(
    'model_revision',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    dateLocal,
    language,
    title,
    body,
    status,
    provenanceJson,
    modelId,
    modelRevision,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_journeyIdMeta);
    }
    if (data.containsKey('date_local')) {
      context.handle(
        _dateLocalMeta,
        dateLocal.isAcceptableOrUnknown(data['date_local']!, _dateLocalMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('provenance_json')) {
      context.handle(
        _provenanceJsonMeta,
        provenanceJson.isAcceptableOrUnknown(
          data['provenance_json']!,
          _provenanceJsonMeta,
        ),
      );
    }
    if (data.containsKey('model_id')) {
      context.handle(
        _modelIdMeta,
        modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta),
      );
    }
    if (data.containsKey('model_revision')) {
      context.handle(
        _modelRevisionMeta,
        modelRevision.isAcceptableOrUnknown(
          data['model_revision']!,
          _modelRevisionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_id'],
      )!,
      dateLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_local'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      provenanceJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provenance_json'],
      ),
      modelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_id'],
      ),
      modelRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_revision'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  JournalEntries createAlias(String alias) {
    return JournalEntries(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final String id;
  final String journeyId;
  final String? dateLocal;
  final String language;
  final String? title;
  final String body;
  final String status;
  final String? provenanceJson;
  final String? modelId;
  final String? modelRevision;
  final int createdAt;
  final int updatedAt;
  const JournalEntry({
    required this.id,
    required this.journeyId,
    this.dateLocal,
    required this.language,
    this.title,
    required this.body,
    required this.status,
    this.provenanceJson,
    this.modelId,
    this.modelRevision,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['journey_id'] = Variable<String>(journeyId);
    if (!nullToAbsent || dateLocal != null) {
      map['date_local'] = Variable<String>(dateLocal);
    }
    map['language'] = Variable<String>(language);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['body'] = Variable<String>(body);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || provenanceJson != null) {
      map['provenance_json'] = Variable<String>(provenanceJson);
    }
    if (!nullToAbsent || modelId != null) {
      map['model_id'] = Variable<String>(modelId);
    }
    if (!nullToAbsent || modelRevision != null) {
      map['model_revision'] = Variable<String>(modelRevision);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      journeyId: Value(journeyId),
      dateLocal: dateLocal == null && nullToAbsent
          ? const Value.absent()
          : Value(dateLocal),
      language: Value(language),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      body: Value(body),
      status: Value(status),
      provenanceJson: provenanceJson == null && nullToAbsent
          ? const Value.absent()
          : Value(provenanceJson),
      modelId: modelId == null && nullToAbsent
          ? const Value.absent()
          : Value(modelId),
      modelRevision: modelRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(modelRevision),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<String>(json['id']),
      journeyId: serializer.fromJson<String>(json['journey_id']),
      dateLocal: serializer.fromJson<String?>(json['date_local']),
      language: serializer.fromJson<String>(json['language']),
      title: serializer.fromJson<String?>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      status: serializer.fromJson<String>(json['status']),
      provenanceJson: serializer.fromJson<String?>(json['provenance_json']),
      modelId: serializer.fromJson<String?>(json['model_id']),
      modelRevision: serializer.fromJson<String?>(json['model_revision']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'journey_id': serializer.toJson<String>(journeyId),
      'date_local': serializer.toJson<String?>(dateLocal),
      'language': serializer.toJson<String>(language),
      'title': serializer.toJson<String?>(title),
      'body': serializer.toJson<String>(body),
      'status': serializer.toJson<String>(status),
      'provenance_json': serializer.toJson<String?>(provenanceJson),
      'model_id': serializer.toJson<String?>(modelId),
      'model_revision': serializer.toJson<String?>(modelRevision),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  JournalEntry copyWith({
    String? id,
    String? journeyId,
    Value<String?> dateLocal = const Value.absent(),
    String? language,
    Value<String?> title = const Value.absent(),
    String? body,
    String? status,
    Value<String?> provenanceJson = const Value.absent(),
    Value<String?> modelId = const Value.absent(),
    Value<String?> modelRevision = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => JournalEntry(
    id: id ?? this.id,
    journeyId: journeyId ?? this.journeyId,
    dateLocal: dateLocal.present ? dateLocal.value : this.dateLocal,
    language: language ?? this.language,
    title: title.present ? title.value : this.title,
    body: body ?? this.body,
    status: status ?? this.status,
    provenanceJson: provenanceJson.present
        ? provenanceJson.value
        : this.provenanceJson,
    modelId: modelId.present ? modelId.value : this.modelId,
    modelRevision: modelRevision.present
        ? modelRevision.value
        : this.modelRevision,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      dateLocal: data.dateLocal.present ? data.dateLocal.value : this.dateLocal,
      language: data.language.present ? data.language.value : this.language,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      status: data.status.present ? data.status.value : this.status,
      provenanceJson: data.provenanceJson.present
          ? data.provenanceJson.value
          : this.provenanceJson,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      modelRevision: data.modelRevision.present
          ? data.modelRevision.value
          : this.modelRevision,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('dateLocal: $dateLocal, ')
          ..write('language: $language, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('status: $status, ')
          ..write('provenanceJson: $provenanceJson, ')
          ..write('modelId: $modelId, ')
          ..write('modelRevision: $modelRevision, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journeyId,
    dateLocal,
    language,
    title,
    body,
    status,
    provenanceJson,
    modelId,
    modelRevision,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.dateLocal == this.dateLocal &&
          other.language == this.language &&
          other.title == this.title &&
          other.body == this.body &&
          other.status == this.status &&
          other.provenanceJson == this.provenanceJson &&
          other.modelId == this.modelId &&
          other.modelRevision == this.modelRevision &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<String> id;
  final Value<String> journeyId;
  final Value<String?> dateLocal;
  final Value<String> language;
  final Value<String?> title;
  final Value<String> body;
  final Value<String> status;
  final Value<String?> provenanceJson;
  final Value<String?> modelId;
  final Value<String?> modelRevision;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.dateLocal = const Value.absent(),
    this.language = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.status = const Value.absent(),
    this.provenanceJson = const Value.absent(),
    this.modelId = const Value.absent(),
    this.modelRevision = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    required String id,
    required String journeyId,
    this.dateLocal = const Value.absent(),
    required String language,
    this.title = const Value.absent(),
    required String body,
    required String status,
    this.provenanceJson = const Value.absent(),
    this.modelId = const Value.absent(),
    this.modelRevision = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       journeyId = Value(journeyId),
       language = Value(language),
       body = Value(body),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<JournalEntry> custom({
    Expression<String>? id,
    Expression<String>? journeyId,
    Expression<String>? dateLocal,
    Expression<String>? language,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? status,
    Expression<String>? provenanceJson,
    Expression<String>? modelId,
    Expression<String>? modelRevision,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (dateLocal != null) 'date_local': dateLocal,
      if (language != null) 'language': language,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (status != null) 'status': status,
      if (provenanceJson != null) 'provenance_json': provenanceJson,
      if (modelId != null) 'model_id': modelId,
      if (modelRevision != null) 'model_revision': modelRevision,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? journeyId,
    Value<String?>? dateLocal,
    Value<String>? language,
    Value<String?>? title,
    Value<String>? body,
    Value<String>? status,
    Value<String?>? provenanceJson,
    Value<String?>? modelId,
    Value<String?>? modelRevision,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      dateLocal: dateLocal ?? this.dateLocal,
      language: language ?? this.language,
      title: title ?? this.title,
      body: body ?? this.body,
      status: status ?? this.status,
      provenanceJson: provenanceJson ?? this.provenanceJson,
      modelId: modelId ?? this.modelId,
      modelRevision: modelRevision ?? this.modelRevision,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<String>(journeyId.value);
    }
    if (dateLocal.present) {
      map['date_local'] = Variable<String>(dateLocal.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (provenanceJson.present) {
      map['provenance_json'] = Variable<String>(provenanceJson.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (modelRevision.present) {
      map['model_revision'] = Variable<String>(modelRevision.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('dateLocal: $dateLocal, ')
          ..write('language: $language, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('status: $status, ')
          ..write('provenanceJson: $provenanceJson, ')
          ..write('modelId: $modelId, ')
          ..write('modelRevision: $modelRevision, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WeatherSnapshots extends Table
    with TableInfo<WeatherSnapshots, WeatherSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WeatherSnapshots(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(id) = 36)',
  );
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  late final GeneratedColumn<String> journeyId = GeneratedColumn<String>(
    'journey_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES journeys(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _timestampUtcMeta = const VerificationMeta(
    'timestampUtc',
  );
  late final GeneratedColumn<int> timestampUtc = GeneratedColumn<int>(
    'timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (latitude BETWEEN -90 AND 90)',
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (longitude BETWEEN -180 AND 180)',
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _providerModelMeta = const VerificationMeta(
    'providerModel',
  );
  late final GeneratedColumn<String> providerModel = GeneratedColumn<String>(
    'provider_model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isReanalysisEstimateMeta =
      const VerificationMeta('isReanalysisEstimate');
  late final GeneratedColumn<int> isReanalysisEstimate = GeneratedColumn<int>(
    'is_reanalysis_estimate',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (is_reanalysis_estimate IN (0, 1))',
  );
  static const VerificationMeta _retrievedUtcMeta = const VerificationMeta(
    'retrievedUtc',
  );
  late final GeneratedColumn<int> retrievedUtc = GeneratedColumn<int>(
    'retrieved_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _dataJsonMeta = const VerificationMeta(
    'dataJson',
  );
  late final GeneratedColumn<String> dataJson = GeneratedColumn<String>(
    'data_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(data_json))',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    timestampUtc,
    latitude,
    longitude,
    provider,
    providerModel,
    isReanalysisEstimate,
    retrievedUtc,
    dataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weather_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeatherSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_journeyIdMeta);
    }
    if (data.containsKey('timestamp_utc')) {
      context.handle(
        _timestampUtcMeta,
        timestampUtc.isAcceptableOrUnknown(
          data['timestamp_utc']!,
          _timestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampUtcMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    if (data.containsKey('provider_model')) {
      context.handle(
        _providerModelMeta,
        providerModel.isAcceptableOrUnknown(
          data['provider_model']!,
          _providerModelMeta,
        ),
      );
    }
    if (data.containsKey('is_reanalysis_estimate')) {
      context.handle(
        _isReanalysisEstimateMeta,
        isReanalysisEstimate.isAcceptableOrUnknown(
          data['is_reanalysis_estimate']!,
          _isReanalysisEstimateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isReanalysisEstimateMeta);
    }
    if (data.containsKey('retrieved_utc')) {
      context.handle(
        _retrievedUtcMeta,
        retrievedUtc.isAcceptableOrUnknown(
          data['retrieved_utc']!,
          _retrievedUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_retrievedUtcMeta);
    }
    if (data.containsKey('data_json')) {
      context.handle(
        _dataJsonMeta,
        dataJson.isAcceptableOrUnknown(data['data_json']!, _dataJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_dataJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeatherSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeatherSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_id'],
      )!,
      timestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_utc'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      providerModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_model'],
      ),
      isReanalysisEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_reanalysis_estimate'],
      )!,
      retrievedUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retrieved_utc'],
      )!,
      dataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_json'],
      )!,
    );
  }

  @override
  WeatherSnapshots createAlias(String alias) {
    return WeatherSnapshots(attachedDatabase, alias);
  }

  @override
  bool get isStrict => true;
  @override
  bool get dontWriteConstraints => true;
}

class WeatherSnapshot extends DataClass implements Insertable<WeatherSnapshot> {
  final String id;
  final String journeyId;
  final int timestampUtc;
  final double latitude;
  final double longitude;
  final String provider;
  final String? providerModel;
  final int isReanalysisEstimate;
  final int retrievedUtc;
  final String dataJson;
  const WeatherSnapshot({
    required this.id,
    required this.journeyId,
    required this.timestampUtc,
    required this.latitude,
    required this.longitude,
    required this.provider,
    this.providerModel,
    required this.isReanalysisEstimate,
    required this.retrievedUtc,
    required this.dataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['journey_id'] = Variable<String>(journeyId);
    map['timestamp_utc'] = Variable<int>(timestampUtc);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['provider'] = Variable<String>(provider);
    if (!nullToAbsent || providerModel != null) {
      map['provider_model'] = Variable<String>(providerModel);
    }
    map['is_reanalysis_estimate'] = Variable<int>(isReanalysisEstimate);
    map['retrieved_utc'] = Variable<int>(retrievedUtc);
    map['data_json'] = Variable<String>(dataJson);
    return map;
  }

  WeatherSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return WeatherSnapshotsCompanion(
      id: Value(id),
      journeyId: Value(journeyId),
      timestampUtc: Value(timestampUtc),
      latitude: Value(latitude),
      longitude: Value(longitude),
      provider: Value(provider),
      providerModel: providerModel == null && nullToAbsent
          ? const Value.absent()
          : Value(providerModel),
      isReanalysisEstimate: Value(isReanalysisEstimate),
      retrievedUtc: Value(retrievedUtc),
      dataJson: Value(dataJson),
    );
  }

  factory WeatherSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeatherSnapshot(
      id: serializer.fromJson<String>(json['id']),
      journeyId: serializer.fromJson<String>(json['journey_id']),
      timestampUtc: serializer.fromJson<int>(json['timestamp_utc']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      provider: serializer.fromJson<String>(json['provider']),
      providerModel: serializer.fromJson<String?>(json['provider_model']),
      isReanalysisEstimate: serializer.fromJson<int>(
        json['is_reanalysis_estimate'],
      ),
      retrievedUtc: serializer.fromJson<int>(json['retrieved_utc']),
      dataJson: serializer.fromJson<String>(json['data_json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'journey_id': serializer.toJson<String>(journeyId),
      'timestamp_utc': serializer.toJson<int>(timestampUtc),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'provider': serializer.toJson<String>(provider),
      'provider_model': serializer.toJson<String?>(providerModel),
      'is_reanalysis_estimate': serializer.toJson<int>(isReanalysisEstimate),
      'retrieved_utc': serializer.toJson<int>(retrievedUtc),
      'data_json': serializer.toJson<String>(dataJson),
    };
  }

  WeatherSnapshot copyWith({
    String? id,
    String? journeyId,
    int? timestampUtc,
    double? latitude,
    double? longitude,
    String? provider,
    Value<String?> providerModel = const Value.absent(),
    int? isReanalysisEstimate,
    int? retrievedUtc,
    String? dataJson,
  }) => WeatherSnapshot(
    id: id ?? this.id,
    journeyId: journeyId ?? this.journeyId,
    timestampUtc: timestampUtc ?? this.timestampUtc,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    provider: provider ?? this.provider,
    providerModel: providerModel.present
        ? providerModel.value
        : this.providerModel,
    isReanalysisEstimate: isReanalysisEstimate ?? this.isReanalysisEstimate,
    retrievedUtc: retrievedUtc ?? this.retrievedUtc,
    dataJson: dataJson ?? this.dataJson,
  );
  WeatherSnapshot copyWithCompanion(WeatherSnapshotsCompanion data) {
    return WeatherSnapshot(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      timestampUtc: data.timestampUtc.present
          ? data.timestampUtc.value
          : this.timestampUtc,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      provider: data.provider.present ? data.provider.value : this.provider,
      providerModel: data.providerModel.present
          ? data.providerModel.value
          : this.providerModel,
      isReanalysisEstimate: data.isReanalysisEstimate.present
          ? data.isReanalysisEstimate.value
          : this.isReanalysisEstimate,
      retrievedUtc: data.retrievedUtc.present
          ? data.retrievedUtc.value
          : this.retrievedUtc,
      dataJson: data.dataJson.present ? data.dataJson.value : this.dataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeatherSnapshot(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('timestampUtc: $timestampUtc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('provider: $provider, ')
          ..write('providerModel: $providerModel, ')
          ..write('isReanalysisEstimate: $isReanalysisEstimate, ')
          ..write('retrievedUtc: $retrievedUtc, ')
          ..write('dataJson: $dataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journeyId,
    timestampUtc,
    latitude,
    longitude,
    provider,
    providerModel,
    isReanalysisEstimate,
    retrievedUtc,
    dataJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeatherSnapshot &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.timestampUtc == this.timestampUtc &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.provider == this.provider &&
          other.providerModel == this.providerModel &&
          other.isReanalysisEstimate == this.isReanalysisEstimate &&
          other.retrievedUtc == this.retrievedUtc &&
          other.dataJson == this.dataJson);
}

class WeatherSnapshotsCompanion extends UpdateCompanion<WeatherSnapshot> {
  final Value<String> id;
  final Value<String> journeyId;
  final Value<int> timestampUtc;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String> provider;
  final Value<String?> providerModel;
  final Value<int> isReanalysisEstimate;
  final Value<int> retrievedUtc;
  final Value<String> dataJson;
  final Value<int> rowid;
  const WeatherSnapshotsCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.timestampUtc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.provider = const Value.absent(),
    this.providerModel = const Value.absent(),
    this.isReanalysisEstimate = const Value.absent(),
    this.retrievedUtc = const Value.absent(),
    this.dataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeatherSnapshotsCompanion.insert({
    required String id,
    required String journeyId,
    required int timestampUtc,
    required double latitude,
    required double longitude,
    required String provider,
    this.providerModel = const Value.absent(),
    required int isReanalysisEstimate,
    required int retrievedUtc,
    required String dataJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       journeyId = Value(journeyId),
       timestampUtc = Value(timestampUtc),
       latitude = Value(latitude),
       longitude = Value(longitude),
       provider = Value(provider),
       isReanalysisEstimate = Value(isReanalysisEstimate),
       retrievedUtc = Value(retrievedUtc),
       dataJson = Value(dataJson);
  static Insertable<WeatherSnapshot> custom({
    Expression<String>? id,
    Expression<String>? journeyId,
    Expression<int>? timestampUtc,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? provider,
    Expression<String>? providerModel,
    Expression<int>? isReanalysisEstimate,
    Expression<int>? retrievedUtc,
    Expression<String>? dataJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (timestampUtc != null) 'timestamp_utc': timestampUtc,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (provider != null) 'provider': provider,
      if (providerModel != null) 'provider_model': providerModel,
      if (isReanalysisEstimate != null)
        'is_reanalysis_estimate': isReanalysisEstimate,
      if (retrievedUtc != null) 'retrieved_utc': retrievedUtc,
      if (dataJson != null) 'data_json': dataJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeatherSnapshotsCompanion copyWith({
    Value<String>? id,
    Value<String>? journeyId,
    Value<int>? timestampUtc,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<String>? provider,
    Value<String?>? providerModel,
    Value<int>? isReanalysisEstimate,
    Value<int>? retrievedUtc,
    Value<String>? dataJson,
    Value<int>? rowid,
  }) {
    return WeatherSnapshotsCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      timestampUtc: timestampUtc ?? this.timestampUtc,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      provider: provider ?? this.provider,
      providerModel: providerModel ?? this.providerModel,
      isReanalysisEstimate: isReanalysisEstimate ?? this.isReanalysisEstimate,
      retrievedUtc: retrievedUtc ?? this.retrievedUtc,
      dataJson: dataJson ?? this.dataJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<String>(journeyId.value);
    }
    if (timestampUtc.present) {
      map['timestamp_utc'] = Variable<int>(timestampUtc.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (providerModel.present) {
      map['provider_model'] = Variable<String>(providerModel.value);
    }
    if (isReanalysisEstimate.present) {
      map['is_reanalysis_estimate'] = Variable<int>(isReanalysisEstimate.value);
    }
    if (retrievedUtc.present) {
      map['retrieved_utc'] = Variable<int>(retrievedUtc.value);
    }
    if (dataJson.present) {
      map['data_json'] = Variable<String>(dataJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeatherSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('timestampUtc: $timestampUtc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('provider: $provider, ')
          ..write('providerModel: $providerModel, ')
          ..write('isReanalysisEstimate: $isReanalysisEstimate, ')
          ..write('retrievedUtc: $retrievedUtc, ')
          ..write('dataJson: $dataJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Journeys journeys = Journeys(this);
  late final GpsPoints gpsPoints = GpsPoints(this);
  late final Index gpsPointsJourneyTime = Index(
    'gps_points_journey_time',
    'CREATE INDEX gps_points_journey_time ON gps_points (journey_id, timestamp_utc)',
  );
  late final Photos photos = Photos(this);
  late final Index photosCaptureTime = Index(
    'photos_capture_time',
    'CREATE INDEX photos_capture_time ON photos (capture_utc)',
  );
  late final Index photosJourney = Index(
    'photos_journey',
    'CREATE INDEX photos_journey ON photos (journey_id)',
  );
  late final VoiceNotes voiceNotes = VoiceNotes(this);
  late final Index voiceNotesJourneyTime = Index(
    'voice_notes_journey_time',
    'CREATE INDEX voice_notes_journey_time ON voice_notes (journey_id, start_utc)',
  );
  late final Transcripts transcripts = Transcripts(this);
  late final Index transcriptsVoiceNote = Index(
    'transcripts_voice_note',
    'CREATE INDEX transcripts_voice_note ON transcripts (voice_note_id)',
  );
  late final JournalEntries journalEntries = JournalEntries(this);
  late final Index journalEntriesJourneyDate = Index(
    'journal_entries_journey_date',
    'CREATE INDEX journal_entries_journey_date ON journal_entries (journey_id, date_local)',
  );
  late final WeatherSnapshots weatherSnapshots = WeatherSnapshots(this);
  late final Index weatherSnapshotsJourneyTime = Index(
    'weather_snapshots_journey_time',
    'CREATE INDEX weather_snapshots_journey_time ON weather_snapshots (journey_id, timestamp_utc)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    journeys,
    gpsPoints,
    gpsPointsJourneyTime,
    photos,
    photosCaptureTime,
    photosJourney,
    voiceNotes,
    voiceNotesJourneyTime,
    transcripts,
    transcriptsVoiceNote,
    journalEntries,
    journalEntriesJourneyDate,
    weatherSnapshots,
    weatherSnapshotsJourneyTime,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journeys',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('gps_points', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journeys',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('photos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journeys',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('voice_notes', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'voice_notes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transcripts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transcripts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transcripts', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journeys',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('journal_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journeys',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('weather_snapshots', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $JourneysCreateCompanionBuilder = JourneysCompanion Function({
  required String id,
  required String title,
  Value<String?> description,
  required int startUtc,
  Value<int?> endUtc,
  required String startTimezoneId,
  Value<String?> endTimezoneId,
  required String status,
  required String recordingProfile,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $JourneysUpdateCompanionBuilder = JourneysCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String?> description,
  Value<int> startUtc,
  Value<int?> endUtc,
  Value<String> startTimezoneId,
  Value<String?> endTimezoneId,
  Value<String> status,
  Value<String> recordingProfile,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $JourneysReferences
    extends BaseReferences<_$AppDatabase, Journeys, Journey> {
  $JourneysReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<GpsPoints, List<GpsPoint>> _gpsPointsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.gpsPoints,
    aliasName: 'journeys__id__gps_points__journey_id',
  );

  $GpsPointsProcessedTableManager get gpsPointsRefs {
    final manager = $GpsPointsTableManager(
      $_db,
      $_db.gpsPoints,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_gpsPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Photos, List<Photo>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'journeys__id__photos__journey_id',
  );

  $PhotosProcessedTableManager get photosRefs {
    final manager = $PhotosTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<VoiceNotes, List<VoiceNote>> _voiceNotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.voiceNotes,
    aliasName: 'journeys__id__voice_notes__journey_id',
  );

  $VoiceNotesProcessedTableManager get voiceNotesRefs {
    final manager = $VoiceNotesTableManager(
      $_db,
      $_db.voiceNotes,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_voiceNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<JournalEntries, List<JournalEntry>>
  _journalEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journalEntries,
    aliasName: 'journeys__id__journal_entries__journey_id',
  );

  $JournalEntriesProcessedTableManager get journalEntriesRefs {
    final manager = $JournalEntriesTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_journalEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<WeatherSnapshots, List<WeatherSnapshot>>
  _weatherSnapshotsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.weatherSnapshots,
    aliasName: 'journeys__id__weather_snapshots__journey_id',
  );

  $WeatherSnapshotsProcessedTableManager get weatherSnapshotsRefs {
    final manager = $WeatherSnapshotsTableManager(
      $_db,
      $_db.weatherSnapshots,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weatherSnapshotsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $JourneysFilterComposer extends Composer<_$AppDatabase, Journeys> {
  $JourneysFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startUtc => $composableBuilder(
    column: $table.startUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endUtc => $composableBuilder(
    column: $table.endUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startTimezoneId => $composableBuilder(
    column: $table.startTimezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endTimezoneId => $composableBuilder(
    column: $table.endTimezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordingProfile => $composableBuilder(
    column: $table.recordingProfile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> gpsPointsRefs(
    Expression<bool> Function($GpsPointsFilterComposer f) f,
  ) {
    final $GpsPointsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gpsPoints,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $GpsPointsFilterComposer(
            $db: $db,
            $table: $db.gpsPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($PhotosFilterComposer f) f,
  ) {
    final $PhotosFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PhotosFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> voiceNotesRefs(
    Expression<bool> Function($VoiceNotesFilterComposer f) f,
  ) {
    final $VoiceNotesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voiceNotes,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VoiceNotesFilterComposer(
            $db: $db,
            $table: $db.voiceNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> journalEntriesRefs(
    Expression<bool> Function($JournalEntriesFilterComposer f) f,
  ) {
    final $JournalEntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JournalEntriesFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> weatherSnapshotsRefs(
    Expression<bool> Function($WeatherSnapshotsFilterComposer f) f,
  ) {
    final $WeatherSnapshotsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weatherSnapshots,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WeatherSnapshotsFilterComposer(
            $db: $db,
            $table: $db.weatherSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $JourneysOrderingComposer extends Composer<_$AppDatabase, Journeys> {
  $JourneysOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startUtc => $composableBuilder(
    column: $table.startUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endUtc => $composableBuilder(
    column: $table.endUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startTimezoneId => $composableBuilder(
    column: $table.startTimezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endTimezoneId => $composableBuilder(
    column: $table.endTimezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordingProfile => $composableBuilder(
    column: $table.recordingProfile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $JourneysAnnotationComposer extends Composer<_$AppDatabase, Journeys> {
  $JourneysAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startUtc =>
      $composableBuilder(column: $table.startUtc, builder: (column) => column);

  GeneratedColumn<int> get endUtc =>
      $composableBuilder(column: $table.endUtc, builder: (column) => column);

  GeneratedColumn<String> get startTimezoneId => $composableBuilder(
    column: $table.startTimezoneId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endTimezoneId => $composableBuilder(
    column: $table.endTimezoneId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get recordingProfile => $composableBuilder(
    column: $table.recordingProfile,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> gpsPointsRefs<T extends Object>(
    Expression<T> Function($GpsPointsAnnotationComposer a) f,
  ) {
    final $GpsPointsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gpsPoints,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $GpsPointsAnnotationComposer(
            $db: $db,
            $table: $db.gpsPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($PhotosAnnotationComposer a) f,
  ) {
    final $PhotosAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PhotosAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> voiceNotesRefs<T extends Object>(
    Expression<T> Function($VoiceNotesAnnotationComposer a) f,
  ) {
    final $VoiceNotesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.voiceNotes,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VoiceNotesAnnotationComposer(
            $db: $db,
            $table: $db.voiceNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> journalEntriesRefs<T extends Object>(
    Expression<T> Function($JournalEntriesAnnotationComposer a) f,
  ) {
    final $JournalEntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JournalEntriesAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> weatherSnapshotsRefs<T extends Object>(
    Expression<T> Function($WeatherSnapshotsAnnotationComposer a) f,
  ) {
    final $WeatherSnapshotsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weatherSnapshots,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WeatherSnapshotsAnnotationComposer(
            $db: $db,
            $table: $db.weatherSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $JourneysTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Journeys,
          Journey,
          $JourneysFilterComposer,
          $JourneysOrderingComposer,
          $JourneysAnnotationComposer,
          $JourneysCreateCompanionBuilder,
          $JourneysUpdateCompanionBuilder,
          (Journey, $JourneysReferences),
          Journey,
          PrefetchHooks Function({
            bool gpsPointsRefs,
            bool photosRefs,
            bool voiceNotesRefs,
            bool journalEntriesRefs,
            bool weatherSnapshotsRefs,
          })
        > {
  $JourneysTableManager(_$AppDatabase db, Journeys table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $JourneysFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $JourneysOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $JourneysAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> startUtc = const Value.absent(),
                Value<int?> endUtc = const Value.absent(),
                Value<String> startTimezoneId = const Value.absent(),
                Value<String?> endTimezoneId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> recordingProfile = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JourneysCompanion(
                id: id,
                title: title,
                description: description,
                startUtc: startUtc,
                endUtc: endUtc,
                startTimezoneId: startTimezoneId,
                endTimezoneId: endTimezoneId,
                status: status,
                recordingProfile: recordingProfile,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> description = const Value.absent(),
                required int startUtc,
                Value<int?> endUtc = const Value.absent(),
                required String startTimezoneId,
                Value<String?> endTimezoneId = const Value.absent(),
                required String status,
                required String recordingProfile,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => JourneysCompanion.insert(
                id: id,
                title: title,
                description: description,
                startUtc: startUtc,
                endUtc: endUtc,
                startTimezoneId: startTimezoneId,
                endTimezoneId: endTimezoneId,
                status: status,
                recordingProfile: recordingProfile,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Journeys, Journey>(table),
                  $JourneysReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                gpsPointsRefs = false,
                photosRefs = false,
                voiceNotesRefs = false,
                journalEntriesRefs = false,
                weatherSnapshotsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (gpsPointsRefs) db.gpsPoints,
                    if (photosRefs) db.photos,
                    if (voiceNotesRefs) db.voiceNotes,
                    if (journalEntriesRefs) db.journalEntries,
                    if (weatherSnapshotsRefs) db.weatherSnapshots,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (gpsPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          Journey,
                          Journeys,
                          GpsPoint,
                          GpsPoints
                        >(
                          currentTable: table,
                          referencedTable: $JourneysReferences
                              ._gpsPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $JourneysReferences(db, table, p0).gpsPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'journey_id',
                          typedResults: items,
                        ),
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          Journey,
                          Journeys,
                          Photo,
                          Photos
                        >(
                          currentTable: table,
                          referencedTable: $JourneysReferences._photosRefsTable(
                            db,
                          ),
                          managerFromTypedResult: (p0) =>
                              $JourneysReferences(db, table, p0).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'journey_id',
                          typedResults: items,
                        ),
                      if (voiceNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Journey,
                          Journeys,
                          VoiceNote,
                          VoiceNotes
                        >(
                          currentTable: table,
                          referencedTable: $JourneysReferences
                              ._voiceNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $JourneysReferences(db, table, p0).voiceNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'journey_id',
                          typedResults: items,
                        ),
                      if (journalEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Journey,
                          Journeys,
                          JournalEntry,
                          JournalEntries
                        >(
                          currentTable: table,
                          referencedTable: $JourneysReferences
                              ._journalEntriesRefsTable(db),
                          managerFromTypedResult: (p0) => $JourneysReferences(
                            db,
                            table,
                            p0,
                          ).journalEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'journey_id',
                          typedResults: items,
                        ),
                      if (weatherSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          Journey,
                          Journeys,
                          WeatherSnapshot,
                          WeatherSnapshots
                        >(
                          currentTable: table,
                          referencedTable: $JourneysReferences
                              ._weatherSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) => $JourneysReferences(
                            db,
                            table,
                            p0,
                          ).weatherSnapshotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'journey_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $JourneysProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Journeys,
      Journey,
      $JourneysFilterComposer,
      $JourneysOrderingComposer,
      $JourneysAnnotationComposer,
      $JourneysCreateCompanionBuilder,
      $JourneysUpdateCompanionBuilder,
      (Journey, $JourneysReferences),
      Journey,
      PrefetchHooks Function({
        bool gpsPointsRefs,
        bool photosRefs,
        bool voiceNotesRefs,
        bool journalEntriesRefs,
        bool weatherSnapshotsRefs,
      })
    >;
typedef $GpsPointsCreateCompanionBuilder = GpsPointsCompanion Function({
  required String id,
  required String journeyId,
  required int timestampUtc,
  required double latitude,
  required double longitude,
  Value<double?> horizontalAccuracyM,
  Value<double?> altitudeM,
  Value<double?> verticalAccuracyM,
  Value<double?> speedMps,
  Value<double?> courseDegrees,
  required String source,
  Value<int?> isMock,
  Value<String?> recordingProfile,
  Value<int> qualityFlags,
  Value<int> rowid,
});
typedef $GpsPointsUpdateCompanionBuilder = GpsPointsCompanion Function({
  Value<String> id,
  Value<String> journeyId,
  Value<int> timestampUtc,
  Value<double> latitude,
  Value<double> longitude,
  Value<double?> horizontalAccuracyM,
  Value<double?> altitudeM,
  Value<double?> verticalAccuracyM,
  Value<double?> speedMps,
  Value<double?> courseDegrees,
  Value<String> source,
  Value<int?> isMock,
  Value<String?> recordingProfile,
  Value<int> qualityFlags,
  Value<int> rowid,
});

final class $GpsPointsReferences
    extends BaseReferences<_$AppDatabase, GpsPoints, GpsPoint> {
  $GpsPointsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Journeys _journeyIdTable(_$AppDatabase db) =>
      db.journeys.createAlias('gps_points__journey_id__journeys__id');

  $JourneysProcessedTableManager get journeyId {
    final $_column = $_itemColumn<String>('journey_id')!;

    final manager = $JourneysTableManager(
      $_db,
      $_db.journeys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $GpsPointsFilterComposer extends Composer<_$AppDatabase, GpsPoints> {
  $GpsPointsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horizontalAccuracyM => $composableBuilder(
    column: $table.horizontalAccuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitudeM => $composableBuilder(
    column: $table.altitudeM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get verticalAccuracyM => $composableBuilder(
    column: $table.verticalAccuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get courseDegrees => $composableBuilder(
    column: $table.courseDegrees,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isMock => $composableBuilder(
    column: $table.isMock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordingProfile => $composableBuilder(
    column: $table.recordingProfile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qualityFlags => $composableBuilder(
    column: $table.qualityFlags,
    builder: (column) => ColumnFilters(column),
  );

  $JourneysFilterComposer get journeyId {
    final $JourneysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysFilterComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $GpsPointsOrderingComposer extends Composer<_$AppDatabase, GpsPoints> {
  $GpsPointsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horizontalAccuracyM => $composableBuilder(
    column: $table.horizontalAccuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitudeM => $composableBuilder(
    column: $table.altitudeM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get verticalAccuracyM => $composableBuilder(
    column: $table.verticalAccuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get courseDegrees => $composableBuilder(
    column: $table.courseDegrees,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isMock => $composableBuilder(
    column: $table.isMock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordingProfile => $composableBuilder(
    column: $table.recordingProfile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qualityFlags => $composableBuilder(
    column: $table.qualityFlags,
    builder: (column) => ColumnOrderings(column),
  );

  $JourneysOrderingComposer get journeyId {
    final $JourneysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysOrderingComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $GpsPointsAnnotationComposer extends Composer<_$AppDatabase, GpsPoints> {
  $GpsPointsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get horizontalAccuracyM => $composableBuilder(
    column: $table.horizontalAccuracyM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get altitudeM =>
      $composableBuilder(column: $table.altitudeM, builder: (column) => column);

  GeneratedColumn<double> get verticalAccuracyM => $composableBuilder(
    column: $table.verticalAccuracyM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedMps =>
      $composableBuilder(column: $table.speedMps, builder: (column) => column);

  GeneratedColumn<double> get courseDegrees => $composableBuilder(
    column: $table.courseDegrees,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get isMock =>
      $composableBuilder(column: $table.isMock, builder: (column) => column);

  GeneratedColumn<String> get recordingProfile => $composableBuilder(
    column: $table.recordingProfile,
    builder: (column) => column,
  );

  GeneratedColumn<int> get qualityFlags => $composableBuilder(
    column: $table.qualityFlags,
    builder: (column) => column,
  );

  $JourneysAnnotationComposer get journeyId {
    final $JourneysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysAnnotationComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $GpsPointsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          GpsPoints,
          GpsPoint,
          $GpsPointsFilterComposer,
          $GpsPointsOrderingComposer,
          $GpsPointsAnnotationComposer,
          $GpsPointsCreateCompanionBuilder,
          $GpsPointsUpdateCompanionBuilder,
          (GpsPoint, $GpsPointsReferences),
          GpsPoint,
          PrefetchHooks Function({bool journeyId})
        > {
  $GpsPointsTableManager(_$AppDatabase db, GpsPoints table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $GpsPointsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $GpsPointsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $GpsPointsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> journeyId = const Value.absent(),
                Value<int> timestampUtc = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<double?> horizontalAccuracyM = const Value.absent(),
                Value<double?> altitudeM = const Value.absent(),
                Value<double?> verticalAccuracyM = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> courseDegrees = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int?> isMock = const Value.absent(),
                Value<String?> recordingProfile = const Value.absent(),
                Value<int> qualityFlags = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GpsPointsCompanion(
                id: id,
                journeyId: journeyId,
                timestampUtc: timestampUtc,
                latitude: latitude,
                longitude: longitude,
                horizontalAccuracyM: horizontalAccuracyM,
                altitudeM: altitudeM,
                verticalAccuracyM: verticalAccuracyM,
                speedMps: speedMps,
                courseDegrees: courseDegrees,
                source: source,
                isMock: isMock,
                recordingProfile: recordingProfile,
                qualityFlags: qualityFlags,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String journeyId,
                required int timestampUtc,
                required double latitude,
                required double longitude,
                Value<double?> horizontalAccuracyM = const Value.absent(),
                Value<double?> altitudeM = const Value.absent(),
                Value<double?> verticalAccuracyM = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> courseDegrees = const Value.absent(),
                required String source,
                Value<int?> isMock = const Value.absent(),
                Value<String?> recordingProfile = const Value.absent(),
                Value<int> qualityFlags = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GpsPointsCompanion.insert(
                id: id,
                journeyId: journeyId,
                timestampUtc: timestampUtc,
                latitude: latitude,
                longitude: longitude,
                horizontalAccuracyM: horizontalAccuracyM,
                altitudeM: altitudeM,
                verticalAccuracyM: verticalAccuracyM,
                speedMps: speedMps,
                courseDegrees: courseDegrees,
                source: source,
                isMock: isMock,
                recordingProfile: recordingProfile,
                qualityFlags: qualityFlags,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<GpsPoints, GpsPoint>(table),
                  $GpsPointsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyId = false}) {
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
                    if (journeyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journeyId,
                        referencedTable: $GpsPointsReferences._journeyIdTable(
                          db,
                        ),
                        referencedColumn: $GpsPointsReferences
                            ._journeyIdTable(db)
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

typedef $GpsPointsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      GpsPoints,
      GpsPoint,
      $GpsPointsFilterComposer,
      $GpsPointsOrderingComposer,
      $GpsPointsAnnotationComposer,
      $GpsPointsCreateCompanionBuilder,
      $GpsPointsUpdateCompanionBuilder,
      (GpsPoint, $GpsPointsReferences),
      GpsPoint,
      PrefetchHooks Function({bool journeyId})
    >;
typedef $PhotosCreateCompanionBuilder = PhotosCompanion Function({
  required String id,
  Value<String?> journeyId,
  Value<String?> externalAssetId,
  Value<String?> managedFilePath,
  Value<String?> thumbnailPath,
  required String mediaType,
  Value<int?> widthPx,
  Value<int?> heightPx,
  Value<int?> orientation,
  Value<int?> fileSizeBytes,
  Value<String?> contentSha256,
  Value<int?> captureUtc,
  Value<int?> captureUtcOffsetMinutes,
  Value<double?> exifLatitude,
  Value<double?> exifLongitude,
  Value<double?> exifAltitudeM,
  Value<double?> matchedLatitude,
  Value<double?> matchedLongitude,
  required String locationSource,
  Value<double?> locationConfidence,
  required int importedUtc,
  Value<String?> metadataJson,
  Value<int> rowid,
});
typedef $PhotosUpdateCompanionBuilder = PhotosCompanion Function({
  Value<String> id,
  Value<String?> journeyId,
  Value<String?> externalAssetId,
  Value<String?> managedFilePath,
  Value<String?> thumbnailPath,
  Value<String> mediaType,
  Value<int?> widthPx,
  Value<int?> heightPx,
  Value<int?> orientation,
  Value<int?> fileSizeBytes,
  Value<String?> contentSha256,
  Value<int?> captureUtc,
  Value<int?> captureUtcOffsetMinutes,
  Value<double?> exifLatitude,
  Value<double?> exifLongitude,
  Value<double?> exifAltitudeM,
  Value<double?> matchedLatitude,
  Value<double?> matchedLongitude,
  Value<String> locationSource,
  Value<double?> locationConfidence,
  Value<int> importedUtc,
  Value<String?> metadataJson,
  Value<int> rowid,
});

final class $PhotosReferences
    extends BaseReferences<_$AppDatabase, Photos, Photo> {
  $PhotosReferences(super.$_db, super.$_table, super.$_typedResult);

  static Journeys _journeyIdTable(_$AppDatabase db) =>
      db.journeys.createAlias('photos__journey_id__journeys__id');

  $JourneysProcessedTableManager? get journeyId {
    final $_column = $_itemColumn<String>('journey_id');
    if ($_column == null) return null;
    final manager = $JourneysTableManager(
      $_db,
      $_db.journeys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $PhotosFilterComposer extends Composer<_$AppDatabase, Photos> {
  $PhotosFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalAssetId => $composableBuilder(
    column: $table.externalAssetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get managedFilePath => $composableBuilder(
    column: $table.managedFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get widthPx => $composableBuilder(
    column: $table.widthPx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get heightPx => $composableBuilder(
    column: $table.heightPx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orientation => $composableBuilder(
    column: $table.orientation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentSha256 => $composableBuilder(
    column: $table.contentSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get captureUtc => $composableBuilder(
    column: $table.captureUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get captureUtcOffsetMinutes => $composableBuilder(
    column: $table.captureUtcOffsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exifLatitude => $composableBuilder(
    column: $table.exifLatitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exifLongitude => $composableBuilder(
    column: $table.exifLongitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exifAltitudeM => $composableBuilder(
    column: $table.exifAltitudeM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get matchedLatitude => $composableBuilder(
    column: $table.matchedLatitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get matchedLongitude => $composableBuilder(
    column: $table.matchedLongitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationSource => $composableBuilder(
    column: $table.locationSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get locationConfidence => $composableBuilder(
    column: $table.locationConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedUtc => $composableBuilder(
    column: $table.importedUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  $JourneysFilterComposer get journeyId {
    final $JourneysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysFilterComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PhotosOrderingComposer extends Composer<_$AppDatabase, Photos> {
  $PhotosOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalAssetId => $composableBuilder(
    column: $table.externalAssetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get managedFilePath => $composableBuilder(
    column: $table.managedFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get widthPx => $composableBuilder(
    column: $table.widthPx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get heightPx => $composableBuilder(
    column: $table.heightPx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orientation => $composableBuilder(
    column: $table.orientation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentSha256 => $composableBuilder(
    column: $table.contentSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get captureUtc => $composableBuilder(
    column: $table.captureUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get captureUtcOffsetMinutes => $composableBuilder(
    column: $table.captureUtcOffsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exifLatitude => $composableBuilder(
    column: $table.exifLatitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exifLongitude => $composableBuilder(
    column: $table.exifLongitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exifAltitudeM => $composableBuilder(
    column: $table.exifAltitudeM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get matchedLatitude => $composableBuilder(
    column: $table.matchedLatitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get matchedLongitude => $composableBuilder(
    column: $table.matchedLongitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationSource => $composableBuilder(
    column: $table.locationSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get locationConfidence => $composableBuilder(
    column: $table.locationConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedUtc => $composableBuilder(
    column: $table.importedUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $JourneysOrderingComposer get journeyId {
    final $JourneysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysOrderingComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PhotosAnnotationComposer extends Composer<_$AppDatabase, Photos> {
  $PhotosAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get externalAssetId => $composableBuilder(
    column: $table.externalAssetId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get managedFilePath => $composableBuilder(
    column: $table.managedFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<int> get widthPx =>
      $composableBuilder(column: $table.widthPx, builder: (column) => column);

  GeneratedColumn<int> get heightPx =>
      $composableBuilder(column: $table.heightPx, builder: (column) => column);

  GeneratedColumn<int> get orientation => $composableBuilder(
    column: $table.orientation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contentSha256 => $composableBuilder(
    column: $table.contentSha256,
    builder: (column) => column,
  );

  GeneratedColumn<int> get captureUtc => $composableBuilder(
    column: $table.captureUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get captureUtcOffsetMinutes => $composableBuilder(
    column: $table.captureUtcOffsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get exifLatitude => $composableBuilder(
    column: $table.exifLatitude,
    builder: (column) => column,
  );

  GeneratedColumn<double> get exifLongitude => $composableBuilder(
    column: $table.exifLongitude,
    builder: (column) => column,
  );

  GeneratedColumn<double> get exifAltitudeM => $composableBuilder(
    column: $table.exifAltitudeM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get matchedLatitude => $composableBuilder(
    column: $table.matchedLatitude,
    builder: (column) => column,
  );

  GeneratedColumn<double> get matchedLongitude => $composableBuilder(
    column: $table.matchedLongitude,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locationSource => $composableBuilder(
    column: $table.locationSource,
    builder: (column) => column,
  );

  GeneratedColumn<double> get locationConfidence => $composableBuilder(
    column: $table.locationConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedUtc => $composableBuilder(
    column: $table.importedUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  $JourneysAnnotationComposer get journeyId {
    final $JourneysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysAnnotationComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PhotosTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Photos,
          Photo,
          $PhotosFilterComposer,
          $PhotosOrderingComposer,
          $PhotosAnnotationComposer,
          $PhotosCreateCompanionBuilder,
          $PhotosUpdateCompanionBuilder,
          (Photo, $PhotosReferences),
          Photo,
          PrefetchHooks Function({bool journeyId})
        > {
  $PhotosTableManager(_$AppDatabase db, Photos table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PhotosFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PhotosOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PhotosAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> journeyId = const Value.absent(),
                Value<String?> externalAssetId = const Value.absent(),
                Value<String?> managedFilePath = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<int?> widthPx = const Value.absent(),
                Value<int?> heightPx = const Value.absent(),
                Value<int?> orientation = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String?> contentSha256 = const Value.absent(),
                Value<int?> captureUtc = const Value.absent(),
                Value<int?> captureUtcOffsetMinutes = const Value.absent(),
                Value<double?> exifLatitude = const Value.absent(),
                Value<double?> exifLongitude = const Value.absent(),
                Value<double?> exifAltitudeM = const Value.absent(),
                Value<double?> matchedLatitude = const Value.absent(),
                Value<double?> matchedLongitude = const Value.absent(),
                Value<String> locationSource = const Value.absent(),
                Value<double?> locationConfidence = const Value.absent(),
                Value<int> importedUtc = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                journeyId: journeyId,
                externalAssetId: externalAssetId,
                managedFilePath: managedFilePath,
                thumbnailPath: thumbnailPath,
                mediaType: mediaType,
                widthPx: widthPx,
                heightPx: heightPx,
                orientation: orientation,
                fileSizeBytes: fileSizeBytes,
                contentSha256: contentSha256,
                captureUtc: captureUtc,
                captureUtcOffsetMinutes: captureUtcOffsetMinutes,
                exifLatitude: exifLatitude,
                exifLongitude: exifLongitude,
                exifAltitudeM: exifAltitudeM,
                matchedLatitude: matchedLatitude,
                matchedLongitude: matchedLongitude,
                locationSource: locationSource,
                locationConfidence: locationConfidence,
                importedUtc: importedUtc,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> journeyId = const Value.absent(),
                Value<String?> externalAssetId = const Value.absent(),
                Value<String?> managedFilePath = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                required String mediaType,
                Value<int?> widthPx = const Value.absent(),
                Value<int?> heightPx = const Value.absent(),
                Value<int?> orientation = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String?> contentSha256 = const Value.absent(),
                Value<int?> captureUtc = const Value.absent(),
                Value<int?> captureUtcOffsetMinutes = const Value.absent(),
                Value<double?> exifLatitude = const Value.absent(),
                Value<double?> exifLongitude = const Value.absent(),
                Value<double?> exifAltitudeM = const Value.absent(),
                Value<double?> matchedLatitude = const Value.absent(),
                Value<double?> matchedLongitude = const Value.absent(),
                required String locationSource,
                Value<double?> locationConfidence = const Value.absent(),
                required int importedUtc,
                Value<String?> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                journeyId: journeyId,
                externalAssetId: externalAssetId,
                managedFilePath: managedFilePath,
                thumbnailPath: thumbnailPath,
                mediaType: mediaType,
                widthPx: widthPx,
                heightPx: heightPx,
                orientation: orientation,
                fileSizeBytes: fileSizeBytes,
                contentSha256: contentSha256,
                captureUtc: captureUtc,
                captureUtcOffsetMinutes: captureUtcOffsetMinutes,
                exifLatitude: exifLatitude,
                exifLongitude: exifLongitude,
                exifAltitudeM: exifAltitudeM,
                matchedLatitude: matchedLatitude,
                matchedLongitude: matchedLongitude,
                locationSource: locationSource,
                locationConfidence: locationConfidence,
                importedUtc: importedUtc,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Photos, Photo>(table),
                  $PhotosReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyId = false}) {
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
                    if (journeyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journeyId,
                        referencedTable: $PhotosReferences._journeyIdTable(db),
                        referencedColumn: $PhotosReferences
                            ._journeyIdTable(db)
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

typedef $PhotosProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Photos,
      Photo,
      $PhotosFilterComposer,
      $PhotosOrderingComposer,
      $PhotosAnnotationComposer,
      $PhotosCreateCompanionBuilder,
      $PhotosUpdateCompanionBuilder,
      (Photo, $PhotosReferences),
      Photo,
      PrefetchHooks Function({bool journeyId})
    >;
typedef $VoiceNotesCreateCompanionBuilder = VoiceNotesCompanion Function({
  required String id,
  Value<String?> journeyId,
  Value<String?> title,
  Value<String?> audioFilePath,
  required String mediaType,
  Value<String?> contentSha256,
  required int startUtc,
  required int endUtc,
  Value<int?> utcOffsetMinutes,
  Value<double?> latitude,
  Value<double?> longitude,
  required String status,
  Value<int> rowid,
});
typedef $VoiceNotesUpdateCompanionBuilder = VoiceNotesCompanion Function({
  Value<String> id,
  Value<String?> journeyId,
  Value<String?> title,
  Value<String?> audioFilePath,
  Value<String> mediaType,
  Value<String?> contentSha256,
  Value<int> startUtc,
  Value<int> endUtc,
  Value<int?> utcOffsetMinutes,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String> status,
  Value<int> rowid,
});

final class $VoiceNotesReferences
    extends BaseReferences<_$AppDatabase, VoiceNotes, VoiceNote> {
  $VoiceNotesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Journeys _journeyIdTable(_$AppDatabase db) =>
      db.journeys.createAlias('voice_notes__journey_id__journeys__id');

  $JourneysProcessedTableManager? get journeyId {
    final $_column = $_itemColumn<String>('journey_id');
    if ($_column == null) return null;
    final manager = $JourneysTableManager(
      $_db,
      $_db.journeys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<Transcripts, List<Transcript>>
  _transcriptsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transcripts,
    aliasName: 'voice_notes__id__transcripts__voice_note_id',
  );

  $TranscriptsProcessedTableManager get transcriptsRefs {
    final manager = $TranscriptsTableManager(
      $_db,
      $_db.transcripts,
    ).filter((f) => f.voiceNoteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_transcriptsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $VoiceNotesFilterComposer extends Composer<_$AppDatabase, VoiceNotes> {
  $VoiceNotesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioFilePath => $composableBuilder(
    column: $table.audioFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentSha256 => $composableBuilder(
    column: $table.contentSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startUtc => $composableBuilder(
    column: $table.startUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endUtc => $composableBuilder(
    column: $table.endUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get utcOffsetMinutes => $composableBuilder(
    column: $table.utcOffsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $JourneysFilterComposer get journeyId {
    final $JourneysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysFilterComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transcriptsRefs(
    Expression<bool> Function($TranscriptsFilterComposer f) f,
  ) {
    final $TranscriptsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transcripts,
      getReferencedColumn: (t) => t.voiceNoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $TranscriptsFilterComposer(
            $db: $db,
            $table: $db.transcripts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $VoiceNotesOrderingComposer extends Composer<_$AppDatabase, VoiceNotes> {
  $VoiceNotesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioFilePath => $composableBuilder(
    column: $table.audioFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentSha256 => $composableBuilder(
    column: $table.contentSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startUtc => $composableBuilder(
    column: $table.startUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endUtc => $composableBuilder(
    column: $table.endUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get utcOffsetMinutes => $composableBuilder(
    column: $table.utcOffsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $JourneysOrderingComposer get journeyId {
    final $JourneysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysOrderingComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $VoiceNotesAnnotationComposer
    extends Composer<_$AppDatabase, VoiceNotes> {
  $VoiceNotesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get audioFilePath => $composableBuilder(
    column: $table.audioFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get contentSha256 => $composableBuilder(
    column: $table.contentSha256,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startUtc =>
      $composableBuilder(column: $table.startUtc, builder: (column) => column);

  GeneratedColumn<int> get endUtc =>
      $composableBuilder(column: $table.endUtc, builder: (column) => column);

  GeneratedColumn<int> get utcOffsetMinutes => $composableBuilder(
    column: $table.utcOffsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $JourneysAnnotationComposer get journeyId {
    final $JourneysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysAnnotationComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transcriptsRefs<T extends Object>(
    Expression<T> Function($TranscriptsAnnotationComposer a) f,
  ) {
    final $TranscriptsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transcripts,
      getReferencedColumn: (t) => t.voiceNoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $TranscriptsAnnotationComposer(
            $db: $db,
            $table: $db.transcripts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $VoiceNotesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          VoiceNotes,
          VoiceNote,
          $VoiceNotesFilterComposer,
          $VoiceNotesOrderingComposer,
          $VoiceNotesAnnotationComposer,
          $VoiceNotesCreateCompanionBuilder,
          $VoiceNotesUpdateCompanionBuilder,
          (VoiceNote, $VoiceNotesReferences),
          VoiceNote,
          PrefetchHooks Function({bool journeyId, bool transcriptsRefs})
        > {
  $VoiceNotesTableManager(_$AppDatabase db, VoiceNotes table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VoiceNotesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VoiceNotesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VoiceNotesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> journeyId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> audioFilePath = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<String?> contentSha256 = const Value.absent(),
                Value<int> startUtc = const Value.absent(),
                Value<int> endUtc = const Value.absent(),
                Value<int?> utcOffsetMinutes = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoiceNotesCompanion(
                id: id,
                journeyId: journeyId,
                title: title,
                audioFilePath: audioFilePath,
                mediaType: mediaType,
                contentSha256: contentSha256,
                startUtc: startUtc,
                endUtc: endUtc,
                utcOffsetMinutes: utcOffsetMinutes,
                latitude: latitude,
                longitude: longitude,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> journeyId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> audioFilePath = const Value.absent(),
                required String mediaType,
                Value<String?> contentSha256 = const Value.absent(),
                required int startUtc,
                required int endUtc,
                Value<int?> utcOffsetMinutes = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => VoiceNotesCompanion.insert(
                id: id,
                journeyId: journeyId,
                title: title,
                audioFilePath: audioFilePath,
                mediaType: mediaType,
                contentSha256: contentSha256,
                startUtc: startUtc,
                endUtc: endUtc,
                utcOffsetMinutes: utcOffsetMinutes,
                latitude: latitude,
                longitude: longitude,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<VoiceNotes, VoiceNote>(table),
                  $VoiceNotesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({journeyId = false, transcriptsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transcriptsRefs) db.transcripts,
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
                        if (journeyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.journeyId,
                            referencedTable: $VoiceNotesReferences
                                ._journeyIdTable(db),
                            referencedColumn: $VoiceNotesReferences
                                ._journeyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transcriptsRefs)
                        await $_getPrefetchedDataByColumns<
                          VoiceNote,
                          VoiceNotes,
                          Transcript,
                          Transcripts
                        >(
                          currentTable: table,
                          referencedTable: $VoiceNotesReferences
                              ._transcriptsRefsTable(db),
                          managerFromTypedResult: (p0) => $VoiceNotesReferences(
                            db,
                            table,
                            p0,
                          ).transcriptsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'voice_note_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $VoiceNotesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      VoiceNotes,
      VoiceNote,
      $VoiceNotesFilterComposer,
      $VoiceNotesOrderingComposer,
      $VoiceNotesAnnotationComposer,
      $VoiceNotesCreateCompanionBuilder,
      $VoiceNotesUpdateCompanionBuilder,
      (VoiceNote, $VoiceNotesReferences),
      VoiceNote,
      PrefetchHooks Function({bool journeyId, bool transcriptsRefs})
    >;
typedef $TranscriptsCreateCompanionBuilder = TranscriptsCompanion Function({
  required String id,
  required String voiceNoteId,
  required String kind,
  Value<String?> derivedFromId,
  required String language,
  required String text$,
  Value<String?> segmentsJson,
  Value<String?> modelId,
  Value<String?> modelRevision,
  required int createdAt,
  Value<int> rowid,
});
typedef $TranscriptsUpdateCompanionBuilder = TranscriptsCompanion Function({
  Value<String> id,
  Value<String> voiceNoteId,
  Value<String> kind,
  Value<String?> derivedFromId,
  Value<String> language,
  Value<String> text$,
  Value<String?> segmentsJson,
  Value<String?> modelId,
  Value<String?> modelRevision,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $TranscriptsReferences
    extends BaseReferences<_$AppDatabase, Transcripts, Transcript> {
  $TranscriptsReferences(super.$_db, super.$_table, super.$_typedResult);

  static VoiceNotes _voiceNoteIdTable(_$AppDatabase db) =>
      db.voiceNotes.createAlias('transcripts__voice_note_id__voice_notes__id');

  $VoiceNotesProcessedTableManager get voiceNoteId {
    final $_column = $_itemColumn<String>('voice_note_id')!;

    final manager = $VoiceNotesTableManager(
      $_db,
      $_db.voiceNotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_voiceNoteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Transcripts _derivedFromIdTable(_$AppDatabase db) => db.transcripts
      .createAlias('transcripts__derived_from_id__transcripts__id');

  $TranscriptsProcessedTableManager? get derivedFromId {
    final $_column = $_itemColumn<String>('derived_from_id');
    if ($_column == null) return null;
    final manager = $TranscriptsTableManager(
      $_db,
      $_db.transcripts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_derivedFromIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $TranscriptsFilterComposer extends Composer<_$AppDatabase, Transcripts> {
  $TranscriptsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get text$ => $composableBuilder(
    column: $table.text$,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get segmentsJson => $composableBuilder(
    column: $table.segmentsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelRevision => $composableBuilder(
    column: $table.modelRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $VoiceNotesFilterComposer get voiceNoteId {
    final $VoiceNotesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voiceNoteId,
      referencedTable: $db.voiceNotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VoiceNotesFilterComposer(
            $db: $db,
            $table: $db.voiceNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $TranscriptsFilterComposer get derivedFromId {
    final $TranscriptsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.derivedFromId,
      referencedTable: $db.transcripts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $TranscriptsFilterComposer(
            $db: $db,
            $table: $db.transcripts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $TranscriptsOrderingComposer
    extends Composer<_$AppDatabase, Transcripts> {
  $TranscriptsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get text$ => $composableBuilder(
    column: $table.text$,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get segmentsJson => $composableBuilder(
    column: $table.segmentsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelRevision => $composableBuilder(
    column: $table.modelRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $VoiceNotesOrderingComposer get voiceNoteId {
    final $VoiceNotesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voiceNoteId,
      referencedTable: $db.voiceNotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VoiceNotesOrderingComposer(
            $db: $db,
            $table: $db.voiceNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $TranscriptsOrderingComposer get derivedFromId {
    final $TranscriptsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.derivedFromId,
      referencedTable: $db.transcripts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $TranscriptsOrderingComposer(
            $db: $db,
            $table: $db.transcripts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $TranscriptsAnnotationComposer
    extends Composer<_$AppDatabase, Transcripts> {
  $TranscriptsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get text$ =>
      $composableBuilder(column: $table.text$, builder: (column) => column);

  GeneratedColumn<String> get segmentsJson => $composableBuilder(
    column: $table.segmentsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);

  GeneratedColumn<String> get modelRevision => $composableBuilder(
    column: $table.modelRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $VoiceNotesAnnotationComposer get voiceNoteId {
    final $VoiceNotesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voiceNoteId,
      referencedTable: $db.voiceNotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VoiceNotesAnnotationComposer(
            $db: $db,
            $table: $db.voiceNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $TranscriptsAnnotationComposer get derivedFromId {
    final $TranscriptsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.derivedFromId,
      referencedTable: $db.transcripts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $TranscriptsAnnotationComposer(
            $db: $db,
            $table: $db.transcripts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $TranscriptsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Transcripts,
          Transcript,
          $TranscriptsFilterComposer,
          $TranscriptsOrderingComposer,
          $TranscriptsAnnotationComposer,
          $TranscriptsCreateCompanionBuilder,
          $TranscriptsUpdateCompanionBuilder,
          (Transcript, $TranscriptsReferences),
          Transcript,
          PrefetchHooks Function({bool voiceNoteId, bool derivedFromId})
        > {
  $TranscriptsTableManager(_$AppDatabase db, Transcripts table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TranscriptsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TranscriptsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TranscriptsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> voiceNoteId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> derivedFromId = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> text$ = const Value.absent(),
                Value<String?> segmentsJson = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<String?> modelRevision = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TranscriptsCompanion(
                id: id,
                voiceNoteId: voiceNoteId,
                kind: kind,
                derivedFromId: derivedFromId,
                language: language,
                text$: text$,
                segmentsJson: segmentsJson,
                modelId: modelId,
                modelRevision: modelRevision,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String voiceNoteId,
                required String kind,
                Value<String?> derivedFromId = const Value.absent(),
                required String language,
                required String text$,
                Value<String?> segmentsJson = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<String?> modelRevision = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => TranscriptsCompanion.insert(
                id: id,
                voiceNoteId: voiceNoteId,
                kind: kind,
                derivedFromId: derivedFromId,
                language: language,
                text$: text$,
                segmentsJson: segmentsJson,
                modelId: modelId,
                modelRevision: modelRevision,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Transcripts, Transcript>(table),
                  $TranscriptsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({voiceNoteId = false, derivedFromId = false}) {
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
                        if (voiceNoteId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.voiceNoteId,
                            referencedTable: $TranscriptsReferences
                                ._voiceNoteIdTable(db),
                            referencedColumn: $TranscriptsReferences
                                ._voiceNoteIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (derivedFromId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.derivedFromId,
                            referencedTable: $TranscriptsReferences
                                ._derivedFromIdTable(db),
                            referencedColumn: $TranscriptsReferences
                                ._derivedFromIdTable(db)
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

typedef $TranscriptsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Transcripts,
      Transcript,
      $TranscriptsFilterComposer,
      $TranscriptsOrderingComposer,
      $TranscriptsAnnotationComposer,
      $TranscriptsCreateCompanionBuilder,
      $TranscriptsUpdateCompanionBuilder,
      (Transcript, $TranscriptsReferences),
      Transcript,
      PrefetchHooks Function({bool voiceNoteId, bool derivedFromId})
    >;
typedef $JournalEntriesCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      required String id,
      required String journeyId,
      Value<String?> dateLocal,
      required String language,
      Value<String?> title,
      required String body,
      required String status,
      Value<String?> provenanceJson,
      Value<String?> modelId,
      Value<String?> modelRevision,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $JournalEntriesUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<String> id,
      Value<String> journeyId,
      Value<String?> dateLocal,
      Value<String> language,
      Value<String?> title,
      Value<String> body,
      Value<String> status,
      Value<String?> provenanceJson,
      Value<String?> modelId,
      Value<String?> modelRevision,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $JournalEntriesReferences
    extends BaseReferences<_$AppDatabase, JournalEntries, JournalEntry> {
  $JournalEntriesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Journeys _journeyIdTable(_$AppDatabase db) =>
      db.journeys.createAlias('journal_entries__journey_id__journeys__id');

  $JourneysProcessedTableManager get journeyId {
    final $_column = $_itemColumn<String>('journey_id')!;

    final manager = $JourneysTableManager(
      $_db,
      $_db.journeys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $JournalEntriesFilterComposer
    extends Composer<_$AppDatabase, JournalEntries> {
  $JournalEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateLocal => $composableBuilder(
    column: $table.dateLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provenanceJson => $composableBuilder(
    column: $table.provenanceJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelRevision => $composableBuilder(
    column: $table.modelRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $JourneysFilterComposer get journeyId {
    final $JourneysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysFilterComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $JournalEntriesOrderingComposer
    extends Composer<_$AppDatabase, JournalEntries> {
  $JournalEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateLocal => $composableBuilder(
    column: $table.dateLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provenanceJson => $composableBuilder(
    column: $table.provenanceJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelRevision => $composableBuilder(
    column: $table.modelRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $JourneysOrderingComposer get journeyId {
    final $JourneysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysOrderingComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $JournalEntriesAnnotationComposer
    extends Composer<_$AppDatabase, JournalEntries> {
  $JournalEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateLocal =>
      $composableBuilder(column: $table.dateLocal, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get provenanceJson => $composableBuilder(
    column: $table.provenanceJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);

  GeneratedColumn<String> get modelRevision => $composableBuilder(
    column: $table.modelRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $JourneysAnnotationComposer get journeyId {
    final $JourneysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysAnnotationComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $JournalEntriesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          JournalEntries,
          JournalEntry,
          $JournalEntriesFilterComposer,
          $JournalEntriesOrderingComposer,
          $JournalEntriesAnnotationComposer,
          $JournalEntriesCreateCompanionBuilder,
          $JournalEntriesUpdateCompanionBuilder,
          (JournalEntry, $JournalEntriesReferences),
          JournalEntry,
          PrefetchHooks Function({bool journeyId})
        > {
  $JournalEntriesTableManager(_$AppDatabase db, JournalEntries table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $JournalEntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $JournalEntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $JournalEntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> journeyId = const Value.absent(),
                Value<String?> dateLocal = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> provenanceJson = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<String?> modelRevision = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                journeyId: journeyId,
                dateLocal: dateLocal,
                language: language,
                title: title,
                body: body,
                status: status,
                provenanceJson: provenanceJson,
                modelId: modelId,
                modelRevision: modelRevision,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String journeyId,
                Value<String?> dateLocal = const Value.absent(),
                required String language,
                Value<String?> title = const Value.absent(),
                required String body,
                required String status,
                Value<String?> provenanceJson = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<String?> modelRevision = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion.insert(
                id: id,
                journeyId: journeyId,
                dateLocal: dateLocal,
                language: language,
                title: title,
                body: body,
                status: status,
                provenanceJson: provenanceJson,
                modelId: modelId,
                modelRevision: modelRevision,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<JournalEntries, JournalEntry>(table),
                  $JournalEntriesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyId = false}) {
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
                    if (journeyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journeyId,
                        referencedTable: $JournalEntriesReferences
                            ._journeyIdTable(db),
                        referencedColumn: $JournalEntriesReferences
                            ._journeyIdTable(db)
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

typedef $JournalEntriesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      JournalEntries,
      JournalEntry,
      $JournalEntriesFilterComposer,
      $JournalEntriesOrderingComposer,
      $JournalEntriesAnnotationComposer,
      $JournalEntriesCreateCompanionBuilder,
      $JournalEntriesUpdateCompanionBuilder,
      (JournalEntry, $JournalEntriesReferences),
      JournalEntry,
      PrefetchHooks Function({bool journeyId})
    >;
typedef $WeatherSnapshotsCreateCompanionBuilder =
    WeatherSnapshotsCompanion Function({
      required String id,
      required String journeyId,
      required int timestampUtc,
      required double latitude,
      required double longitude,
      required String provider,
      Value<String?> providerModel,
      required int isReanalysisEstimate,
      required int retrievedUtc,
      required String dataJson,
      Value<int> rowid,
    });
typedef $WeatherSnapshotsUpdateCompanionBuilder =
    WeatherSnapshotsCompanion Function({
      Value<String> id,
      Value<String> journeyId,
      Value<int> timestampUtc,
      Value<double> latitude,
      Value<double> longitude,
      Value<String> provider,
      Value<String?> providerModel,
      Value<int> isReanalysisEstimate,
      Value<int> retrievedUtc,
      Value<String> dataJson,
      Value<int> rowid,
    });

final class $WeatherSnapshotsReferences
    extends BaseReferences<_$AppDatabase, WeatherSnapshots, WeatherSnapshot> {
  $WeatherSnapshotsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Journeys _journeyIdTable(_$AppDatabase db) =>
      db.journeys.createAlias('weather_snapshots__journey_id__journeys__id');

  $JourneysProcessedTableManager get journeyId {
    final $_column = $_itemColumn<String>('journey_id')!;

    final manager = $JourneysTableManager(
      $_db,
      $_db.journeys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $WeatherSnapshotsFilterComposer
    extends Composer<_$AppDatabase, WeatherSnapshots> {
  $WeatherSnapshotsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerModel => $composableBuilder(
    column: $table.providerModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isReanalysisEstimate => $composableBuilder(
    column: $table.isReanalysisEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retrievedUtc => $composableBuilder(
    column: $table.retrievedUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnFilters(column),
  );

  $JourneysFilterComposer get journeyId {
    final $JourneysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysFilterComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WeatherSnapshotsOrderingComposer
    extends Composer<_$AppDatabase, WeatherSnapshots> {
  $WeatherSnapshotsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerModel => $composableBuilder(
    column: $table.providerModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isReanalysisEstimate => $composableBuilder(
    column: $table.isReanalysisEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retrievedUtc => $composableBuilder(
    column: $table.retrievedUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $JourneysOrderingComposer get journeyId {
    final $JourneysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysOrderingComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WeatherSnapshotsAnnotationComposer
    extends Composer<_$AppDatabase, WeatherSnapshots> {
  $WeatherSnapshotsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get providerModel => $composableBuilder(
    column: $table.providerModel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isReanalysisEstimate => $composableBuilder(
    column: $table.isReanalysisEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retrievedUtc => $composableBuilder(
    column: $table.retrievedUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataJson =>
      $composableBuilder(column: $table.dataJson, builder: (column) => column);

  $JourneysAnnotationComposer get journeyId {
    final $JourneysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $JourneysAnnotationComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WeatherSnapshotsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WeatherSnapshots,
          WeatherSnapshot,
          $WeatherSnapshotsFilterComposer,
          $WeatherSnapshotsOrderingComposer,
          $WeatherSnapshotsAnnotationComposer,
          $WeatherSnapshotsCreateCompanionBuilder,
          $WeatherSnapshotsUpdateCompanionBuilder,
          (WeatherSnapshot, $WeatherSnapshotsReferences),
          WeatherSnapshot,
          PrefetchHooks Function({bool journeyId})
        > {
  $WeatherSnapshotsTableManager(_$AppDatabase db, WeatherSnapshots table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WeatherSnapshotsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WeatherSnapshotsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WeatherSnapshotsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> journeyId = const Value.absent(),
                Value<int> timestampUtc = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<String?> providerModel = const Value.absent(),
                Value<int> isReanalysisEstimate = const Value.absent(),
                Value<int> retrievedUtc = const Value.absent(),
                Value<String> dataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeatherSnapshotsCompanion(
                id: id,
                journeyId: journeyId,
                timestampUtc: timestampUtc,
                latitude: latitude,
                longitude: longitude,
                provider: provider,
                providerModel: providerModel,
                isReanalysisEstimate: isReanalysisEstimate,
                retrievedUtc: retrievedUtc,
                dataJson: dataJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String journeyId,
                required int timestampUtc,
                required double latitude,
                required double longitude,
                required String provider,
                Value<String?> providerModel = const Value.absent(),
                required int isReanalysisEstimate,
                required int retrievedUtc,
                required String dataJson,
                Value<int> rowid = const Value.absent(),
              }) => WeatherSnapshotsCompanion.insert(
                id: id,
                journeyId: journeyId,
                timestampUtc: timestampUtc,
                latitude: latitude,
                longitude: longitude,
                provider: provider,
                providerModel: providerModel,
                isReanalysisEstimate: isReanalysisEstimate,
                retrievedUtc: retrievedUtc,
                dataJson: dataJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WeatherSnapshots, WeatherSnapshot>(table),
                  $WeatherSnapshotsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyId = false}) {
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
                    if (journeyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journeyId,
                        referencedTable: $WeatherSnapshotsReferences
                            ._journeyIdTable(db),
                        referencedColumn: $WeatherSnapshotsReferences
                            ._journeyIdTable(db)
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

typedef $WeatherSnapshotsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WeatherSnapshots,
      WeatherSnapshot,
      $WeatherSnapshotsFilterComposer,
      $WeatherSnapshotsOrderingComposer,
      $WeatherSnapshotsAnnotationComposer,
      $WeatherSnapshotsCreateCompanionBuilder,
      $WeatherSnapshotsUpdateCompanionBuilder,
      (WeatherSnapshot, $WeatherSnapshotsReferences),
      WeatherSnapshot,
      PrefetchHooks Function({bool journeyId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $JourneysTableManager get journeys =>
      $JourneysTableManager(_db, _db.journeys);
  $GpsPointsTableManager get gpsPoints =>
      $GpsPointsTableManager(_db, _db.gpsPoints);
  $PhotosTableManager get photos => $PhotosTableManager(_db, _db.photos);
  $VoiceNotesTableManager get voiceNotes =>
      $VoiceNotesTableManager(_db, _db.voiceNotes);
  $TranscriptsTableManager get transcripts =>
      $TranscriptsTableManager(_db, _db.transcripts);
  $JournalEntriesTableManager get journalEntries =>
      $JournalEntriesTableManager(_db, _db.journalEntries);
  $WeatherSnapshotsTableManager get weatherSnapshots =>
      $WeatherSnapshotsTableManager(_db, _db.weatherSnapshots);
}
