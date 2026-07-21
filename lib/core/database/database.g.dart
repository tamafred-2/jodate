// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $BirthdaysTable extends Birthdays
    with TableInfo<$BirthdaysTable, Birthday> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BirthdaysTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _relationshipMeta = const VerificationMeta(
    'relationship',
  );
  @override
  late final GeneratedColumn<String> relationship = GeneratedColumn<String>(
    'relationship',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remindOnDayMeta = const VerificationMeta(
    'remindOnDay',
  );
  @override
  late final GeneratedColumn<bool> remindOnDay = GeneratedColumn<bool>(
    'remind_on_day',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind_on_day" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remindOneDayBeforeMeta =
      const VerificationMeta('remindOneDayBefore');
  @override
  late final GeneratedColumn<bool> remindOneDayBefore = GeneratedColumn<bool>(
    'remind_one_day_before',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind_one_day_before" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _remindSevenDaysBeforeMeta =
      const VerificationMeta('remindSevenDaysBefore');
  @override
  late final GeneratedColumn<bool> remindSevenDaysBefore =
      GeneratedColumn<bool>(
        'remind_seven_days_before',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("remind_seven_days_before" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9),
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    birthDate,
    isFavorite,
    notes,
    relationship,
    remindOnDay,
    remindOneDayBefore,
    remindSevenDaysBefore,
    reminderHour,
    reminderMinute,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'birthdays';
  @override
  VerificationContext validateIntegrity(
    Insertable<Birthday> instance, {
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
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('relationship')) {
      context.handle(
        _relationshipMeta,
        relationship.isAcceptableOrUnknown(
          data['relationship']!,
          _relationshipMeta,
        ),
      );
    }
    if (data.containsKey('remind_on_day')) {
      context.handle(
        _remindOnDayMeta,
        remindOnDay.isAcceptableOrUnknown(
          data['remind_on_day']!,
          _remindOnDayMeta,
        ),
      );
    }
    if (data.containsKey('remind_one_day_before')) {
      context.handle(
        _remindOneDayBeforeMeta,
        remindOneDayBefore.isAcceptableOrUnknown(
          data['remind_one_day_before']!,
          _remindOneDayBeforeMeta,
        ),
      );
    }
    if (data.containsKey('remind_seven_days_before')) {
      context.handle(
        _remindSevenDaysBeforeMeta,
        remindSevenDaysBefore.isAcceptableOrUnknown(
          data['remind_seven_days_before']!,
          _remindSevenDaysBeforeMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Birthday map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Birthday(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      relationship: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relationship'],
      ),
      remindOnDay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_on_day'],
      )!,
      remindOneDayBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_one_day_before'],
      )!,
      remindSevenDaysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_seven_days_before'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      )!,
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      )!,
    );
  }

  @override
  $BirthdaysTable createAlias(String alias) {
    return $BirthdaysTable(attachedDatabase, alias);
  }
}

class Birthday extends DataClass implements Insertable<Birthday> {
  final int id;
  final String name;
  final DateTime birthDate;
  final bool isFavorite;
  final String? notes;
  final String? relationship;
  final bool remindOnDay;
  final bool remindOneDayBefore;
  final bool remindSevenDaysBefore;
  final int reminderHour;
  final int reminderMinute;
  const Birthday({
    required this.id,
    required this.name,
    required this.birthDate,
    required this.isFavorite,
    this.notes,
    this.relationship,
    required this.remindOnDay,
    required this.remindOneDayBefore,
    required this.remindSevenDaysBefore,
    required this.reminderHour,
    required this.reminderMinute,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['birth_date'] = Variable<DateTime>(birthDate);
    map['is_favorite'] = Variable<bool>(isFavorite);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || relationship != null) {
      map['relationship'] = Variable<String>(relationship);
    }
    map['remind_on_day'] = Variable<bool>(remindOnDay);
    map['remind_one_day_before'] = Variable<bool>(remindOneDayBefore);
    map['remind_seven_days_before'] = Variable<bool>(remindSevenDaysBefore);
    map['reminder_hour'] = Variable<int>(reminderHour);
    map['reminder_minute'] = Variable<int>(reminderMinute);
    return map;
  }

  BirthdaysCompanion toCompanion(bool nullToAbsent) {
    return BirthdaysCompanion(
      id: Value(id),
      name: Value(name),
      birthDate: Value(birthDate),
      isFavorite: Value(isFavorite),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      relationship: relationship == null && nullToAbsent
          ? const Value.absent()
          : Value(relationship),
      remindOnDay: Value(remindOnDay),
      remindOneDayBefore: Value(remindOneDayBefore),
      remindSevenDaysBefore: Value(remindSevenDaysBefore),
      reminderHour: Value(reminderHour),
      reminderMinute: Value(reminderMinute),
    );
  }

  factory Birthday.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Birthday(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      notes: serializer.fromJson<String?>(json['notes']),
      relationship: serializer.fromJson<String?>(json['relationship']),
      remindOnDay: serializer.fromJson<bool>(json['remindOnDay']),
      remindOneDayBefore: serializer.fromJson<bool>(json['remindOneDayBefore']),
      remindSevenDaysBefore: serializer.fromJson<bool>(
        json['remindSevenDaysBefore'],
      ),
      reminderHour: serializer.fromJson<int>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int>(json['reminderMinute']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'notes': serializer.toJson<String?>(notes),
      'relationship': serializer.toJson<String?>(relationship),
      'remindOnDay': serializer.toJson<bool>(remindOnDay),
      'remindOneDayBefore': serializer.toJson<bool>(remindOneDayBefore),
      'remindSevenDaysBefore': serializer.toJson<bool>(remindSevenDaysBefore),
      'reminderHour': serializer.toJson<int>(reminderHour),
      'reminderMinute': serializer.toJson<int>(reminderMinute),
    };
  }

  Birthday copyWith({
    int? id,
    String? name,
    DateTime? birthDate,
    bool? isFavorite,
    Value<String?> notes = const Value.absent(),
    Value<String?> relationship = const Value.absent(),
    bool? remindOnDay,
    bool? remindOneDayBefore,
    bool? remindSevenDaysBefore,
    int? reminderHour,
    int? reminderMinute,
  }) => Birthday(
    id: id ?? this.id,
    name: name ?? this.name,
    birthDate: birthDate ?? this.birthDate,
    isFavorite: isFavorite ?? this.isFavorite,
    notes: notes.present ? notes.value : this.notes,
    relationship: relationship.present ? relationship.value : this.relationship,
    remindOnDay: remindOnDay ?? this.remindOnDay,
    remindOneDayBefore: remindOneDayBefore ?? this.remindOneDayBefore,
    remindSevenDaysBefore: remindSevenDaysBefore ?? this.remindSevenDaysBefore,
    reminderHour: reminderHour ?? this.reminderHour,
    reminderMinute: reminderMinute ?? this.reminderMinute,
  );
  Birthday copyWithCompanion(BirthdaysCompanion data) {
    return Birthday(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      notes: data.notes.present ? data.notes.value : this.notes,
      relationship: data.relationship.present
          ? data.relationship.value
          : this.relationship,
      remindOnDay: data.remindOnDay.present
          ? data.remindOnDay.value
          : this.remindOnDay,
      remindOneDayBefore: data.remindOneDayBefore.present
          ? data.remindOneDayBefore.value
          : this.remindOneDayBefore,
      remindSevenDaysBefore: data.remindSevenDaysBefore.present
          ? data.remindSevenDaysBefore.value
          : this.remindSevenDaysBefore,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Birthday(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('notes: $notes, ')
          ..write('relationship: $relationship, ')
          ..write('remindOnDay: $remindOnDay, ')
          ..write('remindOneDayBefore: $remindOneDayBefore, ')
          ..write('remindSevenDaysBefore: $remindSevenDaysBefore, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    birthDate,
    isFavorite,
    notes,
    relationship,
    remindOnDay,
    remindOneDayBefore,
    remindSevenDaysBefore,
    reminderHour,
    reminderMinute,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Birthday &&
          other.id == this.id &&
          other.name == this.name &&
          other.birthDate == this.birthDate &&
          other.isFavorite == this.isFavorite &&
          other.notes == this.notes &&
          other.relationship == this.relationship &&
          other.remindOnDay == this.remindOnDay &&
          other.remindOneDayBefore == this.remindOneDayBefore &&
          other.remindSevenDaysBefore == this.remindSevenDaysBefore &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute);
}

class BirthdaysCompanion extends UpdateCompanion<Birthday> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> birthDate;
  final Value<bool> isFavorite;
  final Value<String?> notes;
  final Value<String?> relationship;
  final Value<bool> remindOnDay;
  final Value<bool> remindOneDayBefore;
  final Value<bool> remindSevenDaysBefore;
  final Value<int> reminderHour;
  final Value<int> reminderMinute;
  const BirthdaysCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.notes = const Value.absent(),
    this.relationship = const Value.absent(),
    this.remindOnDay = const Value.absent(),
    this.remindOneDayBefore = const Value.absent(),
    this.remindSevenDaysBefore = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
  });
  BirthdaysCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime birthDate,
    this.isFavorite = const Value.absent(),
    this.notes = const Value.absent(),
    this.relationship = const Value.absent(),
    this.remindOnDay = const Value.absent(),
    this.remindOneDayBefore = const Value.absent(),
    this.remindSevenDaysBefore = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
  }) : name = Value(name),
       birthDate = Value(birthDate);
  static Insertable<Birthday> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? birthDate,
    Expression<bool>? isFavorite,
    Expression<String>? notes,
    Expression<String>? relationship,
    Expression<bool>? remindOnDay,
    Expression<bool>? remindOneDayBefore,
    Expression<bool>? remindSevenDaysBefore,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (birthDate != null) 'birth_date': birthDate,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (notes != null) 'notes': notes,
      if (relationship != null) 'relationship': relationship,
      if (remindOnDay != null) 'remind_on_day': remindOnDay,
      if (remindOneDayBefore != null)
        'remind_one_day_before': remindOneDayBefore,
      if (remindSevenDaysBefore != null)
        'remind_seven_days_before': remindSevenDaysBefore,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
    });
  }

  BirthdaysCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? birthDate,
    Value<bool>? isFavorite,
    Value<String?>? notes,
    Value<String?>? relationship,
    Value<bool>? remindOnDay,
    Value<bool>? remindOneDayBefore,
    Value<bool>? remindSevenDaysBefore,
    Value<int>? reminderHour,
    Value<int>? reminderMinute,
  }) {
    return BirthdaysCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      isFavorite: isFavorite ?? this.isFavorite,
      notes: notes ?? this.notes,
      relationship: relationship ?? this.relationship,
      remindOnDay: remindOnDay ?? this.remindOnDay,
      remindOneDayBefore: remindOneDayBefore ?? this.remindOneDayBefore,
      remindSevenDaysBefore:
          remindSevenDaysBefore ?? this.remindSevenDaysBefore,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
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
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (relationship.present) {
      map['relationship'] = Variable<String>(relationship.value);
    }
    if (remindOnDay.present) {
      map['remind_on_day'] = Variable<bool>(remindOnDay.value);
    }
    if (remindOneDayBefore.present) {
      map['remind_one_day_before'] = Variable<bool>(remindOneDayBefore.value);
    }
    if (remindSevenDaysBefore.present) {
      map['remind_seven_days_before'] = Variable<bool>(
        remindSevenDaysBefore.value,
      );
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BirthdaysCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('notes: $notes, ')
          ..write('relationship: $relationship, ')
          ..write('remindOnDay: $remindOnDay, ')
          ..write('remindOneDayBefore: $remindOneDayBefore, ')
          ..write('remindSevenDaysBefore: $remindSevenDaysBefore, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BirthdaysTable birthdays = $BirthdaysTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [birthdays];
}

typedef $$BirthdaysTableCreateCompanionBuilder =
    BirthdaysCompanion Function({
      Value<int> id,
      required String name,
      required DateTime birthDate,
      Value<bool> isFavorite,
      Value<String?> notes,
      Value<String?> relationship,
      Value<bool> remindOnDay,
      Value<bool> remindOneDayBefore,
      Value<bool> remindSevenDaysBefore,
      Value<int> reminderHour,
      Value<int> reminderMinute,
    });
typedef $$BirthdaysTableUpdateCompanionBuilder =
    BirthdaysCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> birthDate,
      Value<bool> isFavorite,
      Value<String?> notes,
      Value<String?> relationship,
      Value<bool> remindOnDay,
      Value<bool> remindOneDayBefore,
      Value<bool> remindSevenDaysBefore,
      Value<int> reminderHour,
      Value<int> reminderMinute,
    });

class $$BirthdaysTableFilterComposer
    extends Composer<_$AppDatabase, $BirthdaysTable> {
  $$BirthdaysTableFilterComposer({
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

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindOnDay => $composableBuilder(
    column: $table.remindOnDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindOneDayBefore => $composableBuilder(
    column: $table.remindOneDayBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindSevenDaysBefore => $composableBuilder(
    column: $table.remindSevenDaysBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BirthdaysTableOrderingComposer
    extends Composer<_$AppDatabase, $BirthdaysTable> {
  $$BirthdaysTableOrderingComposer({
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

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindOnDay => $composableBuilder(
    column: $table.remindOnDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindOneDayBefore => $composableBuilder(
    column: $table.remindOneDayBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindSevenDaysBefore => $composableBuilder(
    column: $table.remindSevenDaysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BirthdaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $BirthdaysTable> {
  $$BirthdaysTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindOnDay => $composableBuilder(
    column: $table.remindOnDay,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindOneDayBefore => $composableBuilder(
    column: $table.remindOneDayBefore,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindSevenDaysBefore => $composableBuilder(
    column: $table.remindSevenDaysBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );
}

class $$BirthdaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BirthdaysTable,
          Birthday,
          $$BirthdaysTableFilterComposer,
          $$BirthdaysTableOrderingComposer,
          $$BirthdaysTableAnnotationComposer,
          $$BirthdaysTableCreateCompanionBuilder,
          $$BirthdaysTableUpdateCompanionBuilder,
          (Birthday, BaseReferences<_$AppDatabase, $BirthdaysTable, Birthday>),
          Birthday,
          PrefetchHooks Function()
        > {
  $$BirthdaysTableTableManager(_$AppDatabase db, $BirthdaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BirthdaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BirthdaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BirthdaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> relationship = const Value.absent(),
                Value<bool> remindOnDay = const Value.absent(),
                Value<bool> remindOneDayBefore = const Value.absent(),
                Value<bool> remindSevenDaysBefore = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
              }) => BirthdaysCompanion(
                id: id,
                name: name,
                birthDate: birthDate,
                isFavorite: isFavorite,
                notes: notes,
                relationship: relationship,
                remindOnDay: remindOnDay,
                remindOneDayBefore: remindOneDayBefore,
                remindSevenDaysBefore: remindSevenDaysBefore,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime birthDate,
                Value<bool> isFavorite = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> relationship = const Value.absent(),
                Value<bool> remindOnDay = const Value.absent(),
                Value<bool> remindOneDayBefore = const Value.absent(),
                Value<bool> remindSevenDaysBefore = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
              }) => BirthdaysCompanion.insert(
                id: id,
                name: name,
                birthDate: birthDate,
                isFavorite: isFavorite,
                notes: notes,
                relationship: relationship,
                remindOnDay: remindOnDay,
                remindOneDayBefore: remindOneDayBefore,
                remindSevenDaysBefore: remindSevenDaysBefore,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BirthdaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BirthdaysTable,
      Birthday,
      $$BirthdaysTableFilterComposer,
      $$BirthdaysTableOrderingComposer,
      $$BirthdaysTableAnnotationComposer,
      $$BirthdaysTableCreateCompanionBuilder,
      $$BirthdaysTableUpdateCompanionBuilder,
      (Birthday, BaseReferences<_$AppDatabase, $BirthdaysTable, Birthday>),
      Birthday,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BirthdaysTableTableManager get birthdays =>
      $$BirthdaysTableTableManager(_db, _db.birthdays);
}
