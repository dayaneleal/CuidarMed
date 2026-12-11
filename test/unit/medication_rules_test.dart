import 'package:cuidar_med/features/medication/domain/entities/medication.dart';
import 'package:cuidar_med/features/medication/domain/entities/schedule.dart';
import 'package:cuidar_med/core/result/result.dart';
import 'package:cuidar_med/features/medication/domain/repositories/medication_repository.dart';
import 'package:cuidar_med/features/medication/domain/use_cases/save_medication.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockMedicationRepository extends Mock implements MedicationRepository {}

void main() {
  final now = DateTime.utc(2026);
  final medication = Medication(
    id: 'medication',
    personAssistedId: 'person',
    name: 'Medicamento',
    status: 'active',
    createdAt: now,
    updatedAt: now,
  );
  final schedule = MedicationSchedule(
    id: 'schedule',
    medicationId: 'medication',
    time: '08:00',
    frequency: 'daily',
    startDate: now,
    status: 'active',
    createdAt: now,
    updatedAt: now,
  );

  test('rejects an invalid medication name', () async {
    final repository = MockMedicationRepository();
    final result = await SaveMedication(repository)(
      medication: Medication(
        id: medication.id,
        personAssistedId: medication.personAssistedId,
        name: ' ',
        status: medication.status,
        createdAt: now,
        updatedAt: now,
      ),
      schedule: schedule,
    );

    expect(result, isA<ErrorResult<void>>());
  });

  test('rejects a schedule without a weekly day', () async {
    final repository = MockMedicationRepository();
    final result = await SaveMedication(repository)(
      medication: medication,
      schedule: MedicationSchedule(
        id: schedule.id,
        medicationId: schedule.medicationId,
        time: schedule.time,
        frequency: 'weekly',
        startDate: schedule.startDate,
        status: schedule.status,
        createdAt: schedule.createdAt,
        updatedAt: schedule.updatedAt,
      ),
    );

    expect(result, isA<ErrorResult<void>>());
  });
}
