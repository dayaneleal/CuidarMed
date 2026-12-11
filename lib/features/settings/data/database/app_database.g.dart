// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? 'app_settings';
  @override
  String get actualTableName => 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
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

  AppSetting copyWith({String? key, String? value}) => AppSetting(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  @override
  String toString() {
    return (StringBuffer('AppSetting(')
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
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<AppSetting> custom({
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

  AppSettingsCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return AppSettingsCompanion(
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
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonsAssistedTable extends PersonsAssisted
    with TableInfo<$PersonsAssistedTable, PersonAssistedRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonsAssistedTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _birthDateMeta =
      const VerificationMeta('birthDate');
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
      'birth_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, birthDate, notes, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'persons_assisted';
  @override
  String get actualTableName => 'persons_assisted';
  @override
  VerificationContext validateIntegrity(Insertable<PersonAssistedRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(_birthDateMeta,
          birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonAssistedRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonAssistedRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      birthDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}birth_date']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PersonsAssistedTable createAlias(String alias) {
    return $PersonsAssistedTable(attachedDatabase, alias);
  }
}

class PersonAssistedRow extends DataClass
    implements Insertable<PersonAssistedRow> {
  final String id;
  final String name;
  final DateTime? birthDate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PersonAssistedRow(
      {required this.id,
      required this.name,
      this.birthDate,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PersonsAssistedCompanion toCompanion(bool nullToAbsent) {
    return PersonsAssistedCompanion(
      id: Value(id),
      name: Value(name),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PersonAssistedRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonAssistedRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      birthDate: serializer.fromJson<DateTime?>(json['birthDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'birthDate': serializer.toJson<DateTime?>(birthDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PersonAssistedRow copyWith(
          {String? id,
          String? name,
          Value<DateTime?> birthDate = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      PersonAssistedRow(
        id: id ?? this.id,
        name: name ?? this.name,
        birthDate: birthDate.present ? birthDate.value : this.birthDate,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('PersonAssistedRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, birthDate, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonAssistedRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.birthDate == this.birthDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PersonsAssistedCompanion extends UpdateCompanion<PersonAssistedRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<DateTime?> birthDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PersonsAssistedCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonsAssistedCompanion.insert({
    required String id,
    required String name,
    this.birthDate = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PersonAssistedRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<DateTime>? birthDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (birthDate != null) 'birth_date': birthDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonsAssistedCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<DateTime?>? birthDate,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PersonsAssistedCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      notes: notes ?? this.notes,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonsAssistedCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, MedicationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _personAssistedIdMeta =
      const VerificationMeta('personAssistedId');
  @override
  late final GeneratedColumn<String> personAssistedId = GeneratedColumn<String>(
      'person_assisted_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _presentationMeta =
      const VerificationMeta('presentation');
  @override
  late final GeneratedColumn<String> presentation = GeneratedColumn<String>(
      'presentation', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _strengthMeta =
      const VerificationMeta('strength');
  @override
  late final GeneratedColumn<String> strength = GeneratedColumn<String>(
      'strength', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
      'form', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _administrationInstructionMeta =
      const VerificationMeta('administrationInstruction');
  @override
  late final GeneratedColumn<String> administrationInstruction =
      GeneratedColumn<String>('administration_instruction', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        personAssistedId,
        name,
        presentation,
        strength,
        form,
        administrationInstruction,
        notes,
        status,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? 'medications';
  @override
  String get actualTableName => 'medications';
  @override
  VerificationContext validateIntegrity(Insertable<MedicationRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('person_assisted_id')) {
      context.handle(
          _personAssistedIdMeta,
          personAssistedId.isAcceptableOrUnknown(
              data['person_assisted_id']!, _personAssistedIdMeta));
    } else if (isInserting) {
      context.missing(_personAssistedIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('presentation')) {
      context.handle(
          _presentationMeta,
          presentation.isAcceptableOrUnknown(
              data['presentation']!, _presentationMeta));
    }
    if (data.containsKey('strength')) {
      context.handle(_strengthMeta,
          strength.isAcceptableOrUnknown(data['strength']!, _strengthMeta));
    }
    if (data.containsKey('form')) {
      context.handle(
          _formMeta, form.isAcceptableOrUnknown(data['form']!, _formMeta));
    }
    if (data.containsKey('administration_instruction')) {
      context.handle(
          _administrationInstructionMeta,
          administrationInstruction.isAcceptableOrUnknown(
              data['administration_instruction']!,
              _administrationInstructionMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      personAssistedId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}person_assisted_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      presentation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}presentation']),
      strength: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}strength']),
      form: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}form']),
      administrationInstruction: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}administration_instruction']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class MedicationRow extends DataClass implements Insertable<MedicationRow> {
  final String id;
  final String personAssistedId;
  final String name;
  final String? presentation;
  final String? strength;
  final String? form;
  final String? administrationInstruction;
  final String? notes;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MedicationRow(
      {required this.id,
      required this.personAssistedId,
      required this.name,
      this.presentation,
      this.strength,
      this.form,
      this.administrationInstruction,
      this.notes,
      required this.status,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['person_assisted_id'] = Variable<String>(personAssistedId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || presentation != null) {
      map['presentation'] = Variable<String>(presentation);
    }
    if (!nullToAbsent || strength != null) {
      map['strength'] = Variable<String>(strength);
    }
    if (!nullToAbsent || form != null) {
      map['form'] = Variable<String>(form);
    }
    if (!nullToAbsent || administrationInstruction != null) {
      map['administration_instruction'] =
          Variable<String>(administrationInstruction);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      personAssistedId: Value(personAssistedId),
      name: Value(name),
      presentation: presentation == null && nullToAbsent
          ? const Value.absent()
          : Value(presentation),
      strength: strength == null && nullToAbsent
          ? const Value.absent()
          : Value(strength),
      form: form == null && nullToAbsent ? const Value.absent() : Value(form),
      administrationInstruction:
          administrationInstruction == null && nullToAbsent
              ? const Value.absent()
              : Value(administrationInstruction),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicationRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationRow(
      id: serializer.fromJson<String>(json['id']),
      personAssistedId: serializer.fromJson<String>(json['personAssistedId']),
      name: serializer.fromJson<String>(json['name']),
      presentation: serializer.fromJson<String?>(json['presentation']),
      strength: serializer.fromJson<String?>(json['strength']),
      form: serializer.fromJson<String?>(json['form']),
      administrationInstruction:
          serializer.fromJson<String?>(json['administrationInstruction']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personAssistedId': serializer.toJson<String>(personAssistedId),
      'name': serializer.toJson<String>(name),
      'presentation': serializer.toJson<String?>(presentation),
      'strength': serializer.toJson<String?>(strength),
      'form': serializer.toJson<String?>(form),
      'administrationInstruction':
          serializer.toJson<String?>(administrationInstruction),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MedicationRow copyWith(
          {String? id,
          String? personAssistedId,
          String? name,
          Value<String?> presentation = const Value.absent(),
          Value<String?> strength = const Value.absent(),
          Value<String?> form = const Value.absent(),
          Value<String?> administrationInstruction = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          String? status,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      MedicationRow(
        id: id ?? this.id,
        personAssistedId: personAssistedId ?? this.personAssistedId,
        name: name ?? this.name,
        presentation:
            presentation.present ? presentation.value : this.presentation,
        strength: strength.present ? strength.value : this.strength,
        form: form.present ? form.value : this.form,
        administrationInstruction: administrationInstruction.present
            ? administrationInstruction.value
            : this.administrationInstruction,
        notes: notes.present ? notes.value : this.notes,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('MedicationRow(')
          ..write('id: $id, ')
          ..write('personAssistedId: $personAssistedId, ')
          ..write('name: $name, ')
          ..write('presentation: $presentation, ')
          ..write('strength: $strength, ')
          ..write('form: $form, ')
          ..write('administrationInstruction: $administrationInstruction, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      personAssistedId,
      name,
      presentation,
      strength,
      form,
      administrationInstruction,
      notes,
      status,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationRow &&
          other.id == this.id &&
          other.personAssistedId == this.personAssistedId &&
          other.name == this.name &&
          other.presentation == this.presentation &&
          other.strength == this.strength &&
          other.form == this.form &&
          other.administrationInstruction == this.administrationInstruction &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationsCompanion extends UpdateCompanion<MedicationRow> {
  final Value<String> id;
  final Value<String> personAssistedId;
  final Value<String> name;
  final Value<String?> presentation;
  final Value<String?> strength;
  final Value<String?> form;
  final Value<String?> administrationInstruction;
  final Value<String?> notes;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.personAssistedId = const Value.absent(),
    this.name = const Value.absent(),
    this.presentation = const Value.absent(),
    this.strength = const Value.absent(),
    this.form = const Value.absent(),
    this.administrationInstruction = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationsCompanion.insert({
    required String id,
    required String personAssistedId,
    required String name,
    this.presentation = const Value.absent(),
    this.strength = const Value.absent(),
    this.form = const Value.absent(),
    this.administrationInstruction = const Value.absent(),
    this.notes = const Value.absent(),
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        personAssistedId = Value(personAssistedId),
        name = Value(name),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<MedicationRow> custom({
    Expression<String>? id,
    Expression<String>? personAssistedId,
    Expression<String>? name,
    Expression<String>? presentation,
    Expression<String>? strength,
    Expression<String>? form,
    Expression<String>? administrationInstruction,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personAssistedId != null) 'person_assisted_id': personAssistedId,
      if (name != null) 'name': name,
      if (presentation != null) 'presentation': presentation,
      if (strength != null) 'strength': strength,
      if (form != null) 'form': form,
      if (administrationInstruction != null)
        'administration_instruction': administrationInstruction,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationsCompanion copyWith(
      {Value<String>? id,
      Value<String>? personAssistedId,
      Value<String>? name,
      Value<String?>? presentation,
      Value<String?>? strength,
      Value<String?>? form,
      Value<String?>? administrationInstruction,
      Value<String?>? notes,
      Value<String>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return MedicationsCompanion(
      id: id ?? this.id,
      personAssistedId: personAssistedId ?? this.personAssistedId,
      name: name ?? this.name,
      presentation: presentation ?? this.presentation,
      strength: strength ?? this.strength,
      form: form ?? this.form,
      administrationInstruction:
          administrationInstruction ?? this.administrationInstruction,
      notes: notes ?? this.notes,
      status: status ?? this.status,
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
    if (personAssistedId.present) {
      map['person_assisted_id'] = Variable<String>(personAssistedId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (presentation.present) {
      map['presentation'] = Variable<String>(presentation.value);
    }
    if (strength.present) {
      map['strength'] = Variable<String>(strength.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (administrationInstruction.present) {
      map['administration_instruction'] =
          Variable<String>(administrationInstruction.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('personAssistedId: $personAssistedId, ')
          ..write('name: $name, ')
          ..write('presentation: $presentation, ')
          ..write('strength: $strength, ')
          ..write('form: $form, ')
          ..write('administrationInstruction: $administrationInstruction, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SchedulesTable extends Schedules
    with TableInfo<$SchedulesTable, ScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<String> time = GeneratedColumn<String>(
      'time', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyMeta =
      const VerificationMeta('frequency');
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
      'frequency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _daysOfWeekMeta =
      const VerificationMeta('daysOfWeek');
  @override
  late final GeneratedColumn<String> daysOfWeek = GeneratedColumn<String>(
      'days_of_week', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _intervalHoursMeta =
      const VerificationMeta('intervalHours');
  @override
  late final GeneratedColumn<int> intervalHours = GeneratedColumn<int>(
      'interval_hours', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        medicationId,
        time,
        frequency,
        daysOfWeek,
        intervalHours,
        startDate,
        endDate,
        status,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? 'schedules';
  @override
  String get actualTableName => 'schedules';
  @override
  VerificationContext validateIntegrity(Insertable<ScheduleRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
          _timeMeta, time.isAcceptableOrUnknown(data['time']!, _timeMeta));
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(_frequencyMeta,
          frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta));
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('days_of_week')) {
      context.handle(
          _daysOfWeekMeta,
          daysOfWeek.isAcceptableOrUnknown(
              data['days_of_week']!, _daysOfWeekMeta));
    }
    if (data.containsKey('interval_hours')) {
      context.handle(
          _intervalHoursMeta,
          intervalHours.isAcceptableOrUnknown(
              data['interval_hours']!, _intervalHoursMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduleRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      time: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time'])!,
      frequency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}frequency'])!,
      daysOfWeek: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}days_of_week']),
      intervalHours: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}interval_hours']),
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SchedulesTable createAlias(String alias) {
    return $SchedulesTable(attachedDatabase, alias);
  }
}

class ScheduleRow extends DataClass implements Insertable<ScheduleRow> {
  final String id;
  final String medicationId;
  final String time;
  final String frequency;
  final String? daysOfWeek;
  final int? intervalHours;
  final DateTime startDate;
  final DateTime? endDate;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ScheduleRow(
      {required this.id,
      required this.medicationId,
      required this.time,
      required this.frequency,
      this.daysOfWeek,
      this.intervalHours,
      required this.startDate,
      this.endDate,
      required this.status,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['time'] = Variable<String>(time);
    map['frequency'] = Variable<String>(frequency);
    if (!nullToAbsent || daysOfWeek != null) {
      map['days_of_week'] = Variable<String>(daysOfWeek);
    }
    if (!nullToAbsent || intervalHours != null) {
      map['interval_hours'] = Variable<int>(intervalHours);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SchedulesCompanion toCompanion(bool nullToAbsent) {
    return SchedulesCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      time: Value(time),
      frequency: Value(frequency),
      daysOfWeek: daysOfWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(daysOfWeek),
      intervalHours: intervalHours == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalHours),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ScheduleRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduleRow(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      time: serializer.fromJson<String>(json['time']),
      frequency: serializer.fromJson<String>(json['frequency']),
      daysOfWeek: serializer.fromJson<String?>(json['daysOfWeek']),
      intervalHours: serializer.fromJson<int?>(json['intervalHours']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'time': serializer.toJson<String>(time),
      'frequency': serializer.toJson<String>(frequency),
      'daysOfWeek': serializer.toJson<String?>(daysOfWeek),
      'intervalHours': serializer.toJson<int?>(intervalHours),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ScheduleRow copyWith(
          {String? id,
          String? medicationId,
          String? time,
          String? frequency,
          Value<String?> daysOfWeek = const Value.absent(),
          Value<int?> intervalHours = const Value.absent(),
          DateTime? startDate,
          Value<DateTime?> endDate = const Value.absent(),
          String? status,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      ScheduleRow(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        time: time ?? this.time,
        frequency: frequency ?? this.frequency,
        daysOfWeek: daysOfWeek.present ? daysOfWeek.value : this.daysOfWeek,
        intervalHours:
            intervalHours.present ? intervalHours.value : this.intervalHours,
        startDate: startDate ?? this.startDate,
        endDate: endDate.present ? endDate.value : this.endDate,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('ScheduleRow(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('time: $time, ')
          ..write('frequency: $frequency, ')
          ..write('daysOfWeek: $daysOfWeek, ')
          ..write('intervalHours: $intervalHours, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, medicationId, time, frequency, daysOfWeek,
      intervalHours, startDate, endDate, status, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleRow &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.time == this.time &&
          other.frequency == this.frequency &&
          other.daysOfWeek == this.daysOfWeek &&
          other.intervalHours == this.intervalHours &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SchedulesCompanion extends UpdateCompanion<ScheduleRow> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<String> time;
  final Value<String> frequency;
  final Value<String?> daysOfWeek;
  final Value<int?> intervalHours;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SchedulesCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.time = const Value.absent(),
    this.frequency = const Value.absent(),
    this.daysOfWeek = const Value.absent(),
    this.intervalHours = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SchedulesCompanion.insert({
    required String id,
    required String medicationId,
    required String time,
    required String frequency,
    this.daysOfWeek = const Value.absent(),
    this.intervalHours = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        medicationId = Value(medicationId),
        time = Value(time),
        frequency = Value(frequency),
        startDate = Value(startDate),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ScheduleRow> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<String>? time,
    Expression<String>? frequency,
    Expression<String>? daysOfWeek,
    Expression<int>? intervalHours,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (time != null) 'time': time,
      if (frequency != null) 'frequency': frequency,
      if (daysOfWeek != null) 'days_of_week': daysOfWeek,
      if (intervalHours != null) 'interval_hours': intervalHours,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SchedulesCompanion copyWith(
      {Value<String>? id,
      Value<String>? medicationId,
      Value<String>? time,
      Value<String>? frequency,
      Value<String?>? daysOfWeek,
      Value<int?>? intervalHours,
      Value<DateTime>? startDate,
      Value<DateTime?>? endDate,
      Value<String>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return SchedulesCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      time: time ?? this.time,
      frequency: frequency ?? this.frequency,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      intervalHours: intervalHours ?? this.intervalHours,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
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
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (daysOfWeek.present) {
      map['days_of_week'] = Variable<String>(daysOfWeek.value);
    }
    if (intervalHours.present) {
      map['interval_hours'] = Variable<int>(intervalHours.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchedulesCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('time: $time, ')
          ..write('frequency: $frequency, ')
          ..write('daysOfWeek: $daysOfWeek, ')
          ..write('intervalHours: $intervalHours, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OccurrencesTable extends Occurrences
    with TableInfo<$OccurrencesTable, OccurrenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduleIdMeta =
      const VerificationMeta('scheduleId');
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
      'schedule_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plannedAtMeta =
      const VerificationMeta('plannedAt');
  @override
  late final GeneratedColumn<DateTime> plannedAt = GeneratedColumn<DateTime>(
      'planned_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _actualAtMeta =
      const VerificationMeta('actualAt');
  @override
  late final GeneratedColumn<DateTime> actualAt = GeneratedColumn<DateTime>(
      'actual_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        scheduleId,
        medicationId,
        plannedAt,
        status,
        actualAt,
        reason,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? 'occurrences';
  @override
  String get actualTableName => 'occurrences';
  @override
  VerificationContext validateIntegrity(Insertable<OccurrenceRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
          _scheduleIdMeta,
          scheduleId.isAcceptableOrUnknown(
              data['schedule_id']!, _scheduleIdMeta));
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('planned_at')) {
      context.handle(_plannedAtMeta,
          plannedAt.isAcceptableOrUnknown(data['planned_at']!, _plannedAtMeta));
    } else if (isInserting) {
      context.missing(_plannedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('actual_at')) {
      context.handle(_actualAtMeta,
          actualAt.isAcceptableOrUnknown(data['actual_at']!, _actualAtMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OccurrenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OccurrenceRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      scheduleId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}schedule_id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      plannedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}planned_at'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      actualAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}actual_at']),
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $OccurrencesTable createAlias(String alias) {
    return $OccurrencesTable(attachedDatabase, alias);
  }
}

class OccurrenceRow extends DataClass implements Insertable<OccurrenceRow> {
  final String id;
  final String scheduleId;
  final String medicationId;
  final DateTime plannedAt;
  final String status;
  final DateTime? actualAt;
  final String? reason;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const OccurrenceRow(
      {required this.id,
      required this.scheduleId,
      required this.medicationId,
      required this.plannedAt,
      required this.status,
      this.actualAt,
      this.reason,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schedule_id'] = Variable<String>(scheduleId);
    map['medication_id'] = Variable<String>(medicationId);
    map['planned_at'] = Variable<DateTime>(plannedAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || actualAt != null) {
      map['actual_at'] = Variable<DateTime>(actualAt);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  OccurrencesCompanion toCompanion(bool nullToAbsent) {
    return OccurrencesCompanion(
      id: Value(id),
      scheduleId: Value(scheduleId),
      medicationId: Value(medicationId),
      plannedAt: Value(plannedAt),
      status: Value(status),
      actualAt: actualAt == null && nullToAbsent
          ? const Value.absent()
          : Value(actualAt),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory OccurrenceRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OccurrenceRow(
      id: serializer.fromJson<String>(json['id']),
      scheduleId: serializer.fromJson<String>(json['scheduleId']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      plannedAt: serializer.fromJson<DateTime>(json['plannedAt']),
      status: serializer.fromJson<String>(json['status']),
      actualAt: serializer.fromJson<DateTime?>(json['actualAt']),
      reason: serializer.fromJson<String?>(json['reason']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scheduleId': serializer.toJson<String>(scheduleId),
      'medicationId': serializer.toJson<String>(medicationId),
      'plannedAt': serializer.toJson<DateTime>(plannedAt),
      'status': serializer.toJson<String>(status),
      'actualAt': serializer.toJson<DateTime?>(actualAt),
      'reason': serializer.toJson<String?>(reason),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  OccurrenceRow copyWith(
          {String? id,
          String? scheduleId,
          String? medicationId,
          DateTime? plannedAt,
          String? status,
          Value<DateTime?> actualAt = const Value.absent(),
          Value<String?> reason = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      OccurrenceRow(
        id: id ?? this.id,
        scheduleId: scheduleId ?? this.scheduleId,
        medicationId: medicationId ?? this.medicationId,
        plannedAt: plannedAt ?? this.plannedAt,
        status: status ?? this.status,
        actualAt: actualAt.present ? actualAt.value : this.actualAt,
        reason: reason.present ? reason.value : this.reason,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  @override
  String toString() {
    return (StringBuffer('OccurrenceRow(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('medicationId: $medicationId, ')
          ..write('plannedAt: $plannedAt, ')
          ..write('status: $status, ')
          ..write('actualAt: $actualAt, ')
          ..write('reason: $reason, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, scheduleId, medicationId, plannedAt,
      status, actualAt, reason, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OccurrenceRow &&
          other.id == this.id &&
          other.scheduleId == this.scheduleId &&
          other.medicationId == this.medicationId &&
          other.plannedAt == this.plannedAt &&
          other.status == this.status &&
          other.actualAt == this.actualAt &&
          other.reason == this.reason &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class OccurrencesCompanion extends UpdateCompanion<OccurrenceRow> {
  final Value<String> id;
  final Value<String> scheduleId;
  final Value<String> medicationId;
  final Value<DateTime> plannedAt;
  final Value<String> status;
  final Value<DateTime?> actualAt;
  final Value<String?> reason;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const OccurrencesCompanion({
    this.id = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.plannedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.actualAt = const Value.absent(),
    this.reason = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OccurrencesCompanion.insert({
    required String id,
    required String scheduleId,
    required String medicationId,
    required DateTime plannedAt,
    required String status,
    this.actualAt = const Value.absent(),
    this.reason = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        scheduleId = Value(scheduleId),
        medicationId = Value(medicationId),
        plannedAt = Value(plannedAt),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<OccurrenceRow> custom({
    Expression<String>? id,
    Expression<String>? scheduleId,
    Expression<String>? medicationId,
    Expression<DateTime>? plannedAt,
    Expression<String>? status,
    Expression<DateTime>? actualAt,
    Expression<String>? reason,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (medicationId != null) 'medication_id': medicationId,
      if (plannedAt != null) 'planned_at': plannedAt,
      if (status != null) 'status': status,
      if (actualAt != null) 'actual_at': actualAt,
      if (reason != null) 'reason': reason,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OccurrencesCompanion copyWith(
      {Value<String>? id,
      Value<String>? scheduleId,
      Value<String>? medicationId,
      Value<DateTime>? plannedAt,
      Value<String>? status,
      Value<DateTime?>? actualAt,
      Value<String?>? reason,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return OccurrencesCompanion(
      id: id ?? this.id,
      scheduleId: scheduleId ?? this.scheduleId,
      medicationId: medicationId ?? this.medicationId,
      plannedAt: plannedAt ?? this.plannedAt,
      status: status ?? this.status,
      actualAt: actualAt ?? this.actualAt,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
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
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (plannedAt.present) {
      map['planned_at'] = Variable<DateTime>(plannedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (actualAt.present) {
      map['actual_at'] = Variable<DateTime>(actualAt.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('medicationId: $medicationId, ')
          ..write('plannedAt: $plannedAt, ')
          ..write('status: $status, ')
          ..write('actualAt: $actualAt, ')
          ..write('reason: $reason, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecordEventsTable extends RecordEvents
    with TableInfo<$RecordEventsTable, RecordEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _occurredAtMeta =
      const VerificationMeta('occurredAt');
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
      'occurred_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _actorLabelMeta =
      const VerificationMeta('actorLabel');
  @override
  late final GeneratedColumn<String> actorLabel = GeneratedColumn<String>(
      'actor_label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _supersedesEventIdMeta =
      const VerificationMeta('supersedesEventId');
  @override
  late final GeneratedColumn<String> supersedesEventId =
      GeneratedColumn<String>('supersedes_event_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        entityType,
        entityId,
        eventType,
        occurredAt,
        recordedAt,
        actorLabel,
        payload,
        reason,
        supersedesEventId
      ];
  @override
  String get aliasedName => _alias ?? 'record_events';
  @override
  String get actualTableName => 'record_events';
  @override
  VerificationContext validateIntegrity(Insertable<RecordEventRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
          _occurredAtMeta,
          occurredAt.isAcceptableOrUnknown(
              data['occurred_at']!, _occurredAtMeta));
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('actor_label')) {
      context.handle(
          _actorLabelMeta,
          actorLabel.isAcceptableOrUnknown(
              data['actor_label']!, _actorLabelMeta));
    } else if (isInserting) {
      context.missing(_actorLabelMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('supersedes_event_id')) {
      context.handle(
          _supersedesEventIdMeta,
          supersedesEventId.isAcceptableOrUnknown(
              data['supersedes_event_id']!, _supersedesEventIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecordEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecordEventRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type'])!,
      occurredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}occurred_at'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      actorLabel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}actor_label'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      supersedesEventId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}supersedes_event_id']),
    );
  }

  @override
  $RecordEventsTable createAlias(String alias) {
    return $RecordEventsTable(attachedDatabase, alias);
  }
}

class RecordEventRow extends DataClass implements Insertable<RecordEventRow> {
  final String id;
  final String entityType;
  final String entityId;
  final String eventType;
  final DateTime occurredAt;
  final DateTime recordedAt;
  final String actorLabel;
  final String payload;
  final String? reason;
  final String? supersedesEventId;
  const RecordEventRow(
      {required this.id,
      required this.entityType,
      required this.entityId,
      required this.eventType,
      required this.occurredAt,
      required this.recordedAt,
      required this.actorLabel,
      required this.payload,
      this.reason,
      this.supersedesEventId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['event_type'] = Variable<String>(eventType);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['actor_label'] = Variable<String>(actorLabel);
    map['payload'] = Variable<String>(payload);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || supersedesEventId != null) {
      map['supersedes_event_id'] = Variable<String>(supersedesEventId);
    }
    return map;
  }

  RecordEventsCompanion toCompanion(bool nullToAbsent) {
    return RecordEventsCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      eventType: Value(eventType),
      occurredAt: Value(occurredAt),
      recordedAt: Value(recordedAt),
      actorLabel: Value(actorLabel),
      payload: Value(payload),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      supersedesEventId: supersedesEventId == null && nullToAbsent
          ? const Value.absent()
          : Value(supersedesEventId),
    );
  }

  factory RecordEventRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecordEventRow(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      actorLabel: serializer.fromJson<String>(json['actorLabel']),
      payload: serializer.fromJson<String>(json['payload']),
      reason: serializer.fromJson<String?>(json['reason']),
      supersedesEventId:
          serializer.fromJson<String?>(json['supersedesEventId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'eventType': serializer.toJson<String>(eventType),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'actorLabel': serializer.toJson<String>(actorLabel),
      'payload': serializer.toJson<String>(payload),
      'reason': serializer.toJson<String?>(reason),
      'supersedesEventId': serializer.toJson<String?>(supersedesEventId),
    };
  }

  RecordEventRow copyWith(
          {String? id,
          String? entityType,
          String? entityId,
          String? eventType,
          DateTime? occurredAt,
          DateTime? recordedAt,
          String? actorLabel,
          String? payload,
          Value<String?> reason = const Value.absent(),
          Value<String?> supersedesEventId = const Value.absent()}) =>
      RecordEventRow(
        id: id ?? this.id,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        eventType: eventType ?? this.eventType,
        occurredAt: occurredAt ?? this.occurredAt,
        recordedAt: recordedAt ?? this.recordedAt,
        actorLabel: actorLabel ?? this.actorLabel,
        payload: payload ?? this.payload,
        reason: reason.present ? reason.value : this.reason,
        supersedesEventId: supersedesEventId.present
            ? supersedesEventId.value
            : this.supersedesEventId,
      );
  @override
  String toString() {
    return (StringBuffer('RecordEventRow(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('actorLabel: $actorLabel, ')
          ..write('payload: $payload, ')
          ..write('reason: $reason, ')
          ..write('supersedesEventId: $supersedesEventId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entityType, entityId, eventType,
      occurredAt, recordedAt, actorLabel, payload, reason, supersedesEventId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecordEventRow &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.eventType == this.eventType &&
          other.occurredAt == this.occurredAt &&
          other.recordedAt == this.recordedAt &&
          other.actorLabel == this.actorLabel &&
          other.payload == this.payload &&
          other.reason == this.reason &&
          other.supersedesEventId == this.supersedesEventId);
}

class RecordEventsCompanion extends UpdateCompanion<RecordEventRow> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> eventType;
  final Value<DateTime> occurredAt;
  final Value<DateTime> recordedAt;
  final Value<String> actorLabel;
  final Value<String> payload;
  final Value<String?> reason;
  final Value<String?> supersedesEventId;
  final Value<int> rowid;
  const RecordEventsCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.actorLabel = const Value.absent(),
    this.payload = const Value.absent(),
    this.reason = const Value.absent(),
    this.supersedesEventId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordEventsCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required String eventType,
    required DateTime occurredAt,
    required DateTime recordedAt,
    required String actorLabel,
    required String payload,
    this.reason = const Value.absent(),
    this.supersedesEventId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        entityType = Value(entityType),
        entityId = Value(entityId),
        eventType = Value(eventType),
        occurredAt = Value(occurredAt),
        recordedAt = Value(recordedAt),
        actorLabel = Value(actorLabel),
        payload = Value(payload);
  static Insertable<RecordEventRow> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? eventType,
    Expression<DateTime>? occurredAt,
    Expression<DateTime>? recordedAt,
    Expression<String>? actorLabel,
    Expression<String>? payload,
    Expression<String>? reason,
    Expression<String>? supersedesEventId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (eventType != null) 'event_type': eventType,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (actorLabel != null) 'actor_label': actorLabel,
      if (payload != null) 'payload': payload,
      if (reason != null) 'reason': reason,
      if (supersedesEventId != null) 'supersedes_event_id': supersedesEventId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordEventsCompanion copyWith(
      {Value<String>? id,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? eventType,
      Value<DateTime>? occurredAt,
      Value<DateTime>? recordedAt,
      Value<String>? actorLabel,
      Value<String>? payload,
      Value<String?>? reason,
      Value<String?>? supersedesEventId,
      Value<int>? rowid}) {
    return RecordEventsCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
      recordedAt: recordedAt ?? this.recordedAt,
      actorLabel: actorLabel ?? this.actorLabel,
      payload: payload ?? this.payload,
      reason: reason ?? this.reason,
      supersedesEventId: supersedesEventId ?? this.supersedesEventId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (actorLabel.present) {
      map['actor_label'] = Variable<String>(actorLabel.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (supersedesEventId.present) {
      map['supersedes_event_id'] = Variable<String>(supersedesEventId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordEventsCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('actorLabel: $actorLabel, ')
          ..write('payload: $payload, ')
          ..write('reason: $reason, ')
          ..write('supersedesEventId: $supersedesEventId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PharmacotherapyChangesTable extends PharmacotherapyChanges
    with TableInfo<$PharmacotherapyChangesTable, PharmacotherapyChangeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PharmacotherapyChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _changeTypeMeta =
      const VerificationMeta('changeType');
  @override
  late final GeneratedColumn<String> changeType = GeneratedColumn<String>(
      'change_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _beforeSnapshotMeta =
      const VerificationMeta('beforeSnapshot');
  @override
  late final GeneratedColumn<String> beforeSnapshot = GeneratedColumn<String>(
      'before_snapshot', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _afterSnapshotMeta =
      const VerificationMeta('afterSnapshot');
  @override
  late final GeneratedColumn<String> afterSnapshot = GeneratedColumn<String>(
      'after_snapshot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _actorLabelMeta =
      const VerificationMeta('actorLabel');
  @override
  late final GeneratedColumn<String> actorLabel = GeneratedColumn<String>(
      'actor_label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        medicationId,
        changeType,
        beforeSnapshot,
        afterSnapshot,
        recordedAt,
        actorLabel,
        reason
      ];
  @override
  String get aliasedName => _alias ?? 'pharmacotherapy_changes';
  @override
  String get actualTableName => 'pharmacotherapy_changes';
  @override
  VerificationContext validateIntegrity(
      Insertable<PharmacotherapyChangeRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('change_type')) {
      context.handle(
          _changeTypeMeta,
          changeType.isAcceptableOrUnknown(
              data['change_type']!, _changeTypeMeta));
    } else if (isInserting) {
      context.missing(_changeTypeMeta);
    }
    if (data.containsKey('before_snapshot')) {
      context.handle(
          _beforeSnapshotMeta,
          beforeSnapshot.isAcceptableOrUnknown(
              data['before_snapshot']!, _beforeSnapshotMeta));
    }
    if (data.containsKey('after_snapshot')) {
      context.handle(
          _afterSnapshotMeta,
          afterSnapshot.isAcceptableOrUnknown(
              data['after_snapshot']!, _afterSnapshotMeta));
    } else if (isInserting) {
      context.missing(_afterSnapshotMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('actor_label')) {
      context.handle(
          _actorLabelMeta,
          actorLabel.isAcceptableOrUnknown(
              data['actor_label']!, _actorLabelMeta));
    } else if (isInserting) {
      context.missing(_actorLabelMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PharmacotherapyChangeRow map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PharmacotherapyChangeRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      changeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}change_type'])!,
      beforeSnapshot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}before_snapshot']),
      afterSnapshot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}after_snapshot'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      actorLabel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}actor_label'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
    );
  }

  @override
  $PharmacotherapyChangesTable createAlias(String alias) {
    return $PharmacotherapyChangesTable(attachedDatabase, alias);
  }
}

class PharmacotherapyChangeRow extends DataClass
    implements Insertable<PharmacotherapyChangeRow> {
  final String id;
  final String medicationId;
  final String changeType;
  final String? beforeSnapshot;
  final String afterSnapshot;
  final DateTime recordedAt;
  final String actorLabel;
  final String? reason;
  const PharmacotherapyChangeRow(
      {required this.id,
      required this.medicationId,
      required this.changeType,
      this.beforeSnapshot,
      required this.afterSnapshot,
      required this.recordedAt,
      required this.actorLabel,
      this.reason});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['change_type'] = Variable<String>(changeType);
    if (!nullToAbsent || beforeSnapshot != null) {
      map['before_snapshot'] = Variable<String>(beforeSnapshot);
    }
    map['after_snapshot'] = Variable<String>(afterSnapshot);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['actor_label'] = Variable<String>(actorLabel);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  PharmacotherapyChangesCompanion toCompanion(bool nullToAbsent) {
    return PharmacotherapyChangesCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      changeType: Value(changeType),
      beforeSnapshot: beforeSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(beforeSnapshot),
      afterSnapshot: Value(afterSnapshot),
      recordedAt: Value(recordedAt),
      actorLabel: Value(actorLabel),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
    );
  }

  factory PharmacotherapyChangeRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PharmacotherapyChangeRow(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      changeType: serializer.fromJson<String>(json['changeType']),
      beforeSnapshot: serializer.fromJson<String?>(json['beforeSnapshot']),
      afterSnapshot: serializer.fromJson<String>(json['afterSnapshot']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      actorLabel: serializer.fromJson<String>(json['actorLabel']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'changeType': serializer.toJson<String>(changeType),
      'beforeSnapshot': serializer.toJson<String?>(beforeSnapshot),
      'afterSnapshot': serializer.toJson<String>(afterSnapshot),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'actorLabel': serializer.toJson<String>(actorLabel),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  PharmacotherapyChangeRow copyWith(
          {String? id,
          String? medicationId,
          String? changeType,
          Value<String?> beforeSnapshot = const Value.absent(),
          String? afterSnapshot,
          DateTime? recordedAt,
          String? actorLabel,
          Value<String?> reason = const Value.absent()}) =>
      PharmacotherapyChangeRow(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        changeType: changeType ?? this.changeType,
        beforeSnapshot:
            beforeSnapshot.present ? beforeSnapshot.value : this.beforeSnapshot,
        afterSnapshot: afterSnapshot ?? this.afterSnapshot,
        recordedAt: recordedAt ?? this.recordedAt,
        actorLabel: actorLabel ?? this.actorLabel,
        reason: reason.present ? reason.value : this.reason,
      );
  @override
  String toString() {
    return (StringBuffer('PharmacotherapyChangeRow(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('changeType: $changeType, ')
          ..write('beforeSnapshot: $beforeSnapshot, ')
          ..write('afterSnapshot: $afterSnapshot, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('actorLabel: $actorLabel, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, medicationId, changeType, beforeSnapshot,
      afterSnapshot, recordedAt, actorLabel, reason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PharmacotherapyChangeRow &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.changeType == this.changeType &&
          other.beforeSnapshot == this.beforeSnapshot &&
          other.afterSnapshot == this.afterSnapshot &&
          other.recordedAt == this.recordedAt &&
          other.actorLabel == this.actorLabel &&
          other.reason == this.reason);
}

class PharmacotherapyChangesCompanion
    extends UpdateCompanion<PharmacotherapyChangeRow> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<String> changeType;
  final Value<String?> beforeSnapshot;
  final Value<String> afterSnapshot;
  final Value<DateTime> recordedAt;
  final Value<String> actorLabel;
  final Value<String?> reason;
  final Value<int> rowid;
  const PharmacotherapyChangesCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.changeType = const Value.absent(),
    this.beforeSnapshot = const Value.absent(),
    this.afterSnapshot = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.actorLabel = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PharmacotherapyChangesCompanion.insert({
    required String id,
    required String medicationId,
    required String changeType,
    this.beforeSnapshot = const Value.absent(),
    required String afterSnapshot,
    required DateTime recordedAt,
    required String actorLabel,
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        medicationId = Value(medicationId),
        changeType = Value(changeType),
        afterSnapshot = Value(afterSnapshot),
        recordedAt = Value(recordedAt),
        actorLabel = Value(actorLabel);
  static Insertable<PharmacotherapyChangeRow> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<String>? changeType,
    Expression<String>? beforeSnapshot,
    Expression<String>? afterSnapshot,
    Expression<DateTime>? recordedAt,
    Expression<String>? actorLabel,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (changeType != null) 'change_type': changeType,
      if (beforeSnapshot != null) 'before_snapshot': beforeSnapshot,
      if (afterSnapshot != null) 'after_snapshot': afterSnapshot,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (actorLabel != null) 'actor_label': actorLabel,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PharmacotherapyChangesCompanion copyWith(
      {Value<String>? id,
      Value<String>? medicationId,
      Value<String>? changeType,
      Value<String?>? beforeSnapshot,
      Value<String>? afterSnapshot,
      Value<DateTime>? recordedAt,
      Value<String>? actorLabel,
      Value<String?>? reason,
      Value<int>? rowid}) {
    return PharmacotherapyChangesCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      changeType: changeType ?? this.changeType,
      beforeSnapshot: beforeSnapshot ?? this.beforeSnapshot,
      afterSnapshot: afterSnapshot ?? this.afterSnapshot,
      recordedAt: recordedAt ?? this.recordedAt,
      actorLabel: actorLabel ?? this.actorLabel,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (changeType.present) {
      map['change_type'] = Variable<String>(changeType.value);
    }
    if (beforeSnapshot.present) {
      map['before_snapshot'] = Variable<String>(beforeSnapshot.value);
    }
    if (afterSnapshot.present) {
      map['after_snapshot'] = Variable<String>(afterSnapshot.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (actorLabel.present) {
      map['actor_label'] = Variable<String>(actorLabel.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PharmacotherapyChangesCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('changeType: $changeType, ')
          ..write('beforeSnapshot: $beforeSnapshot, ')
          ..write('afterSnapshot: $afterSnapshot, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('actorLabel: $actorLabel, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GeneralNotesTable extends GeneralNotes
    with TableInfo<$GeneralNotesTable, GeneralNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GeneralNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _personAssistedIdMeta =
      const VerificationMeta('personAssistedId');
  @override
  late final GeneratedColumn<String> personAssistedId = GeneratedColumn<String>(
      'person_assisted_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _actorLabelMeta =
      const VerificationMeta('actorLabel');
  @override
  late final GeneratedColumn<String> actorLabel = GeneratedColumn<String>(
      'actor_label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, personAssistedId, content, recordedAt, actorLabel];
  @override
  String get aliasedName => _alias ?? 'general_notes';
  @override
  String get actualTableName => 'general_notes';
  @override
  VerificationContext validateIntegrity(Insertable<GeneralNoteRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('person_assisted_id')) {
      context.handle(
          _personAssistedIdMeta,
          personAssistedId.isAcceptableOrUnknown(
              data['person_assisted_id']!, _personAssistedIdMeta));
    } else if (isInserting) {
      context.missing(_personAssistedIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('actor_label')) {
      context.handle(
          _actorLabelMeta,
          actorLabel.isAcceptableOrUnknown(
              data['actor_label']!, _actorLabelMeta));
    } else if (isInserting) {
      context.missing(_actorLabelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GeneralNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GeneralNoteRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      personAssistedId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}person_assisted_id'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      actorLabel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}actor_label'])!,
    );
  }

  @override
  $GeneralNotesTable createAlias(String alias) {
    return $GeneralNotesTable(attachedDatabase, alias);
  }
}

class GeneralNoteRow extends DataClass implements Insertable<GeneralNoteRow> {
  final String id;
  final String personAssistedId;
  final String content;
  final DateTime recordedAt;
  final String actorLabel;
  const GeneralNoteRow(
      {required this.id,
      required this.personAssistedId,
      required this.content,
      required this.recordedAt,
      required this.actorLabel});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['person_assisted_id'] = Variable<String>(personAssistedId);
    map['content'] = Variable<String>(content);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['actor_label'] = Variable<String>(actorLabel);
    return map;
  }

  GeneralNotesCompanion toCompanion(bool nullToAbsent) {
    return GeneralNotesCompanion(
      id: Value(id),
      personAssistedId: Value(personAssistedId),
      content: Value(content),
      recordedAt: Value(recordedAt),
      actorLabel: Value(actorLabel),
    );
  }

  factory GeneralNoteRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GeneralNoteRow(
      id: serializer.fromJson<String>(json['id']),
      personAssistedId: serializer.fromJson<String>(json['personAssistedId']),
      content: serializer.fromJson<String>(json['content']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      actorLabel: serializer.fromJson<String>(json['actorLabel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personAssistedId': serializer.toJson<String>(personAssistedId),
      'content': serializer.toJson<String>(content),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'actorLabel': serializer.toJson<String>(actorLabel),
    };
  }

  GeneralNoteRow copyWith(
          {String? id,
          String? personAssistedId,
          String? content,
          DateTime? recordedAt,
          String? actorLabel}) =>
      GeneralNoteRow(
        id: id ?? this.id,
        personAssistedId: personAssistedId ?? this.personAssistedId,
        content: content ?? this.content,
        recordedAt: recordedAt ?? this.recordedAt,
        actorLabel: actorLabel ?? this.actorLabel,
      );
  @override
  String toString() {
    return (StringBuffer('GeneralNoteRow(')
          ..write('id: $id, ')
          ..write('personAssistedId: $personAssistedId, ')
          ..write('content: $content, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('actorLabel: $actorLabel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, personAssistedId, content, recordedAt, actorLabel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GeneralNoteRow &&
          other.id == this.id &&
          other.personAssistedId == this.personAssistedId &&
          other.content == this.content &&
          other.recordedAt == this.recordedAt &&
          other.actorLabel == this.actorLabel);
}

class GeneralNotesCompanion extends UpdateCompanion<GeneralNoteRow> {
  final Value<String> id;
  final Value<String> personAssistedId;
  final Value<String> content;
  final Value<DateTime> recordedAt;
  final Value<String> actorLabel;
  final Value<int> rowid;
  const GeneralNotesCompanion({
    this.id = const Value.absent(),
    this.personAssistedId = const Value.absent(),
    this.content = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.actorLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GeneralNotesCompanion.insert({
    required String id,
    required String personAssistedId,
    required String content,
    required DateTime recordedAt,
    required String actorLabel,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        personAssistedId = Value(personAssistedId),
        content = Value(content),
        recordedAt = Value(recordedAt),
        actorLabel = Value(actorLabel);
  static Insertable<GeneralNoteRow> custom({
    Expression<String>? id,
    Expression<String>? personAssistedId,
    Expression<String>? content,
    Expression<DateTime>? recordedAt,
    Expression<String>? actorLabel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personAssistedId != null) 'person_assisted_id': personAssistedId,
      if (content != null) 'content': content,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (actorLabel != null) 'actor_label': actorLabel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GeneralNotesCompanion copyWith(
      {Value<String>? id,
      Value<String>? personAssistedId,
      Value<String>? content,
      Value<DateTime>? recordedAt,
      Value<String>? actorLabel,
      Value<int>? rowid}) {
    return GeneralNotesCompanion(
      id: id ?? this.id,
      personAssistedId: personAssistedId ?? this.personAssistedId,
      content: content ?? this.content,
      recordedAt: recordedAt ?? this.recordedAt,
      actorLabel: actorLabel ?? this.actorLabel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (personAssistedId.present) {
      map['person_assisted_id'] = Variable<String>(personAssistedId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (actorLabel.present) {
      map['actor_label'] = Variable<String>(actorLabel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GeneralNotesCompanion(')
          ..write('id: $id, ')
          ..write('personAssistedId: $personAssistedId, ')
          ..write('content: $content, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('actorLabel: $actorLabel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $PersonsAssistedTable personsAssisted =
      $PersonsAssistedTable(this);
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $SchedulesTable schedules = $SchedulesTable(this);
  late final $OccurrencesTable occurrences = $OccurrencesTable(this);
  late final $RecordEventsTable recordEvents = $RecordEventsTable(this);
  late final $PharmacotherapyChangesTable pharmacotherapyChanges =
      $PharmacotherapyChangesTable(this);
  late final $GeneralNotesTable generalNotes = $GeneralNotesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        appSettings,
        personsAssisted,
        medications,
        schedules,
        occurrences,
        recordEvents,
        pharmacotherapyChanges,
        generalNotes
      ];
}
