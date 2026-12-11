import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../settings/data/database/app_database.dart';
import '../../domain/entities/occurrence.dart';
import '../../domain/repositories/occurrence_repository.dart';

class OccurrenceRepositoryImpl implements OccurrenceRepository {
  const OccurrenceRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<List<MedicationOccurrence>> listForDate(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    final query = _database.select(_database.occurrences).join([
      innerJoin(
        _database.medications,
        _database.medications.id.equalsExp(_database.occurrences.medicationId),
      ),
    ])
      ..where(
        _database.occurrences.plannedAt.isBetweenValues(start, end) &
            (_database.medications.status.equals('active') |
                _database.occurrences.status.isNotValue('pending')),
      )
      ..orderBy([
        OrderingTerm.asc(_database.occurrences.plannedAt),
      ]);
    final rows = await query.get();
    return rows.map((row) {
      final occurrence = row.readTable(_database.occurrences);
      final medication = row.readTable(_database.medications);
      return _toDomain(occurrence, medication.name);
    }).toList();
  }

  @override
  Future<void> ensureOccurrencesForDate(DateTime date) async {
    final day = DateTime(date.year, date.month, date.day);
    final schedules = await (_database.select(_database.schedules)
          ..where((row) => row.status.equals('active')))
        .get();
    final medications = await (_database.select(_database.medications)
          ..where((row) => row.status.equals('active')))
        .get();
    final medicationIds = medications.map((row) => row.id).toSet();

    for (final schedule in schedules) {
      final startDay = DateTime(
        schedule.startDate.year,
        schedule.startDate.month,
        schedule.startDate.day,
      );
      final endDay = schedule.endDate == null
          ? null
          : DateTime(
              schedule.endDate!.year,
              schedule.endDate!.month,
              schedule.endDate!.day,
            );
      if (!medicationIds.contains(schedule.medicationId) ||
          day.isBefore(startDay) ||
          (endDay != null && day.isAfter(endDay))) {
        continue;
      }
      if (!_matches(schedule, day)) {
        continue;
      }
      final time = schedule.time.split(':');
      final plannedAt = DateTime(
        day.year,
        day.month,
        day.day,
        int.parse(time[0]),
        int.parse(time[1]),
      );
      final existing = await (_database.select(_database.occurrences)
            ..where(
              (row) =>
                  row.scheduleId.equals(schedule.id) &
                  row.plannedAt.equals(plannedAt),
            ))
          .getSingleOrNull();
      if (existing != null) {
        continue;
      }
      await _database.into(_database.occurrences).insert(
            OccurrencesCompanion.insert(
              id: const Uuid().v4(),
              scheduleId: schedule.id,
              medicationId: schedule.medicationId,
              plannedAt: plannedAt,
              status: 'pending',
              createdAt: DateTime.now().toUtc(),
              updatedAt: DateTime.now().toUtc(),
            ),
          );
    }
  }

  @override
  Future<void> register({
    required String occurrenceId,
    required String status,
    required DateTime actualAt,
    String? reason,
    String? notes,
    bool correction = false,
  }) async {
    final occurrence = await (_database.select(_database.occurrences)
          ..where((row) => row.id.equals(occurrenceId)))
        .getSingle();
    final now = DateTime.now().toUtc();
    await _database.transaction(() async {
      await (_database.update(_database.occurrences)
            ..where((row) => row.id.equals(occurrenceId)))
          .write(
        OccurrencesCompanion(
          status: Value(status),
          actualAt: Value(actualAt),
          reason: Value(reason),
          notes: Value(notes),
          updatedAt: Value(now),
        ),
      );
      await _database.into(_database.recordEvents).insert(
            RecordEventsCompanion.insert(
              id: const Uuid().v4(),
              entityType: 'occurrence',
              entityId: occurrenceId,
              eventType:
                  correction ? 'occurrenceCorrected' : 'occurrenceRegistered',
              occurredAt: actualAt,
              recordedAt: now,
              actorLabel: 'Cuidador',
              payload: jsonEncode({
                'previousStatus': occurrence.status,
                'status': status,
                'actualAt': actualAt.toIso8601String(),
              }),
              reason: Value(reason),
              supersedesEventId: Value(correction ? occurrenceId : null),
            ),
          );
    });
  }

  bool _matches(ScheduleRow schedule, DateTime day) {
    switch (schedule.frequency) {
      case 'daily':
        return true;
      case 'weekly':
        final days = schedule.daysOfWeek == null
            ? <int>[]
            : (jsonDecode(schedule.daysOfWeek!) as List<dynamic>)
                .map((value) => value as int)
                .toList();
        return days.contains(day.weekday);
      case 'interval':
        final difference = day.difference(
          DateTime(
            schedule.startDate.year,
            schedule.startDate.month,
            schedule.startDate.day,
          ),
        );
        final interval = schedule.intervalHours ?? 24;
        return difference.inHours % interval == 0;
      case 'asNeeded':
        return false;
      default:
        return false;
    }
  }

  MedicationOccurrence _toDomain(OccurrenceRow row, String medicationName) {
    return MedicationOccurrence(
      id: row.id,
      scheduleId: row.scheduleId,
      medicationId: row.medicationId,
      medicationName: medicationName,
      plannedAt: row.plannedAt,
      status: row.status,
      actualAt: row.actualAt,
      reason: row.reason,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
