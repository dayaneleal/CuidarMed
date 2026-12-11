import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../settings/data/database/app_database.dart';
import '../../domain/entities/medication.dart';
import '../../domain/entities/schedule.dart';
import '../../domain/repositories/medication_repository.dart';

class MedicationRepositoryImpl implements MedicationRepository {
  const MedicationRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<String?> getPersonAssistedId() async {
    final row = await (_database.select(_database.personsAssisted)..limit(1))
        .getSingleOrNull();
    return row?.id;
  }

  @override
  Future<List<Medication>> list({bool activeOnly = false}) async {
    final query = _database.select(_database.medications)
      ..orderBy([(row) => OrderingTerm.asc(row.name)]);
    if (activeOnly) {
      query.where((row) => row.status.equals('active'));
    }
    final rows = await query.get();
    return rows.map(_toMedication).toList();
  }

  @override
  Future<List<MedicationSchedule>> schedulesFor(String medicationId) async {
    final rows = await (_database.select(_database.schedules)
          ..where((row) => row.medicationId.equals(medicationId)))
        .get();
    return rows.map(_toSchedule).toList();
  }

  @override
  Future<void> save(
    Medication medication,
    MedicationSchedule schedule,
  ) async {
    await _database.transaction(() async {
      await _database.into(_database.medications).insertOnConflictUpdate(
            MedicationsCompanion.insert(
              id: medication.id,
              personAssistedId: medication.personAssistedId,
              name: medication.name.trim(),
              presentation: Value(medication.presentation),
              strength: Value(medication.strength),
              form: Value(medication.form),
              administrationInstruction:
                  Value(medication.administrationInstruction),
              notes: Value(medication.notes),
              status: medication.status,
              createdAt: medication.createdAt,
              updatedAt: medication.updatedAt,
            ),
          );
      await _database.into(_database.schedules).insertOnConflictUpdate(
            SchedulesCompanion.insert(
              id: schedule.id,
              medicationId: schedule.medicationId,
              time: schedule.time,
              frequency: schedule.frequency,
              daysOfWeek: Value(
                schedule.daysOfWeek == null
                    ? null
                    : jsonEncode(schedule.daysOfWeek),
              ),
              intervalHours: Value(schedule.intervalHours),
              startDate: schedule.startDate,
              endDate: Value(schedule.endDate),
              status: schedule.status,
              createdAt: schedule.createdAt,
              updatedAt: schedule.updatedAt,
            ),
          );
      await (_database.delete(_database.occurrences)
            ..where(
              (row) =>
                  row.scheduleId.equals(schedule.id) &
                  row.status.equals('pending'),
            ))
          .go();
    });
  }

  @override
  Future<void> setStatus(String medicationId, String status) async {
    await _database.transaction(() async {
      await (_database.update(_database.medications)
            ..where((row) => row.id.equals(medicationId)))
          .write(
        MedicationsCompanion(
          status: Value(status),
          updatedAt: Value(DateTime.now().toUtc()),
        ),
      );
      if (status != 'active') {
        await (_database.delete(_database.occurrences)
              ..where(
                (row) =>
                    row.medicationId.equals(medicationId) &
                    row.status.equals('pending'),
              ))
            .go();
      }
      await recordChange(
        medicationId: medicationId,
        changeType: status == 'active' ? 'activated' : 'deactivated',
        afterSnapshot: status,
      );
    });
  }

  @override
  Future<void> delete(String medicationId) async {
    await _database.transaction(() async {
      await (_database.delete(_database.occurrences)
            ..where((row) => row.medicationId.equals(medicationId)))
          .go();
      await (_database.delete(_database.schedules)
            ..where((row) => row.medicationId.equals(medicationId)))
          .go();
      await (_database.delete(_database.pharmacotherapyChanges)
            ..where((row) => row.medicationId.equals(medicationId)))
          .go();
      await (_database.delete(_database.medications)
            ..where((row) => row.id.equals(medicationId)))
          .go();
    });
  }

  @override
  Future<void> recordChange({
    required String medicationId,
    required String changeType,
    required String afterSnapshot,
    String? beforeSnapshot,
    String? reason,
  }) async {
    await _database.into(_database.pharmacotherapyChanges).insert(
          PharmacotherapyChangesCompanion.insert(
            id: const Uuid().v4(),
            medicationId: medicationId,
            changeType: changeType,
            beforeSnapshot: Value(beforeSnapshot),
            afterSnapshot: afterSnapshot,
            recordedAt: DateTime.now().toUtc(),
            actorLabel: 'Cuidador',
            reason: Value(reason),
          ),
        );
  }

  Medication _toMedication(MedicationRow row) {
    return Medication(
      id: row.id,
      personAssistedId: row.personAssistedId,
      name: row.name,
      presentation: row.presentation,
      strength: row.strength,
      form: row.form,
      administrationInstruction: row.administrationInstruction,
      notes: row.notes,
      status: row.status,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  MedicationSchedule _toSchedule(ScheduleRow row) {
    return MedicationSchedule(
      id: row.id,
      medicationId: row.medicationId,
      time: row.time,
      frequency: row.frequency,
      daysOfWeek: row.daysOfWeek == null
          ? null
          : (jsonDecode(row.daysOfWeek!) as List<dynamic>)
              .map((value) => value as int)
              .toList(),
      intervalHours: row.intervalHours,
      startDate: row.startDate,
      endDate: row.endDate,
      status: row.status,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
