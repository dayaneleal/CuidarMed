import '../entities/medication.dart';
import '../entities/schedule.dart';

abstract class MedicationRepository {
  Future<String?> getPersonAssistedId();

  Future<List<Medication>> list({bool activeOnly});

  Future<List<MedicationSchedule>> schedulesFor(String medicationId);

  Future<void> save(Medication medication, MedicationSchedule schedule);

  Future<void> setStatus(String medicationId, String status);

  Future<void> delete(String medicationId);

  Future<void> recordChange({
    required String medicationId,
    required String changeType,
    required String afterSnapshot,
    String? beforeSnapshot,
    String? reason,
  });
}
