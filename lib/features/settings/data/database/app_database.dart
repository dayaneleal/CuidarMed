import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('AppSetting')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DataClassName('PersonAssistedRow')
class PersonsAssisted extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  DateTimeColumn get birthDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('MedicationRow')
class Medications extends Table {
  TextColumn get id => text()();
  TextColumn get personAssistedId => text()();
  TextColumn get name => text()();
  TextColumn get presentation => text().nullable()();
  TextColumn get strength => text().nullable()();
  TextColumn get form => text().nullable()();
  TextColumn get administrationInstruction => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ScheduleRow')
class Schedules extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text()();
  TextColumn get time => text()();
  TextColumn get frequency => text()();
  TextColumn get daysOfWeek => text().nullable()();
  IntColumn get intervalHours => integer().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('OccurrenceRow')
class Occurrences extends Table {
  TextColumn get id => text()();
  TextColumn get scheduleId => text()();
  TextColumn get medicationId => text()();
  DateTimeColumn get plannedAt => dateTime()();
  TextColumn get status => text()();
  DateTimeColumn get actualAt => dateTime().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('RecordEventRow')
class RecordEvents extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get eventType => text()();
  DateTimeColumn get occurredAt => dateTime()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get actorLabel => text()();
  TextColumn get payload => text()();
  TextColumn get reason => text().nullable()();
  TextColumn get supersedesEventId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PharmacotherapyChangeRow')
class PharmacotherapyChanges extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text()();
  TextColumn get changeType => text()();
  TextColumn get beforeSnapshot => text().nullable()();
  TextColumn get afterSnapshot => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get actorLabel => text()();
  TextColumn get reason => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('GeneralNoteRow')
class GeneralNotes extends Table {
  TextColumn get id => text()();
  TextColumn get personAssistedId => text()();
  TextColumn get content => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get actorLabel => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    AppSettings,
    PersonsAssisted,
    Medications,
    Schedules,
    Occurrences,
    RecordEvents,
    PharmacotherapyChanges,
    GeneralNotes,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor executor) : super(executor);

  static Future<AppDatabase> open() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(path.join(directory.path, 'cuidarmed.sqlite'));
    return AppDatabase(NativeDatabase.createInBackground(file));
  }

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) => migrator.createAll(),
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            await migrator.createTable(personsAssisted);
            await migrator.createTable(medications);
            await migrator.createTable(schedules);
            await migrator.createTable(occurrences);
            await migrator.createTable(recordEvents);
            await migrator.createTable(pharmacotherapyChanges);
            await migrator.createTable(generalNotes);
          }
        },
      );

  Future<String?> readSetting(String key) async {
    final query = select(appSettings)..where((row) => row.key.equals(key));
    final setting = await query.getSingleOrNull();
    return setting?.value;
  }

  Future<void> writeSetting(String key, String value) {
    return into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(key: key, value: value),
    );
  }

  Future<void> deleteAllData() async {
    await transaction(() async {
      await delete(generalNotes).go();
      await delete(pharmacotherapyChanges).go();
      await delete(recordEvents).go();
      await delete(occurrences).go();
      await delete(schedules).go();
      await delete(medications).go();
      await delete(personsAssisted).go();
      await delete(appSettings).go();
    });
  }
}
