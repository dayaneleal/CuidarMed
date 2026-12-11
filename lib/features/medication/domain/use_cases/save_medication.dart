import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/medication.dart';
import '../entities/schedule.dart';
import '../repositories/medication_repository.dart';

class SaveMedication {
  const SaveMedication(this._repository);

  final MedicationRepository _repository;

  Future<Result<void>> call({
    required Medication medication,
    required MedicationSchedule schedule,
  }) async {
    if (medication.name.trim().length < 2) {
      return const ErrorResult(
        ValidationFailure('Informe o nome do medicamento.'),
      );
    }
    if (!RegExp(r'^([01]\d|2[0-3]):[0-5]\d$').hasMatch(schedule.time)) {
      return const ErrorResult(
        ValidationFailure('Informe um horário válido.'),
      );
    }
    if (schedule.frequency == 'weekly' &&
        (schedule.daysOfWeek == null || schedule.daysOfWeek!.isEmpty)) {
      return const ErrorResult(
        ValidationFailure('Selecione ao menos um dia da semana.'),
      );
    }
    if (schedule.frequency == 'interval' &&
        (schedule.intervalHours == null || schedule.intervalHours! <= 0)) {
      return const ErrorResult(
        ValidationFailure('Informe um intervalo maior que zero.'),
      );
    }
    if (schedule.endDate != null &&
        schedule.endDate!.isBefore(schedule.startDate)) {
      return const ErrorResult(
        ValidationFailure('A data final não pode anteceder a inicial.'),
      );
    }

    try {
      await _repository.save(medication, schedule);
      await _repository.recordChange(
        medicationId: medication.id,
        changeType: 'created',
        afterSnapshot: '${medication.name}|${schedule.time}',
      );
      return const Success(null);
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível salvar o medicamento.'),
      );
    }
  }
}
