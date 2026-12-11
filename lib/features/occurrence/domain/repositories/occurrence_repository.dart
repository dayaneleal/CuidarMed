import '../entities/occurrence.dart';

abstract class OccurrenceRepository {
  Future<List<MedicationOccurrence>> listForDate(DateTime date);

  Future<void> ensureOccurrencesForDate(DateTime date);

  Future<void> register({
    required String occurrenceId,
    required String status,
    required DateTime actualAt,
    String? reason,
    String? notes,
    bool correction = false,
  });
}
