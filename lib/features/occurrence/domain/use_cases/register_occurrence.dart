import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../repositories/occurrence_repository.dart';

class RegisterOccurrence {
  const RegisterOccurrence(this._repository);

  final OccurrenceRepository _repository;

  Future<Result<void>> call({
    required String occurrenceId,
    required String status,
    required DateTime actualAt,
    String? reason,
    String? notes,
    bool correction = false,
  }) async {
    if (actualAt.isAfter(DateTime.now())) {
      return const ErrorResult(
        ValidationFailure('A hora real não pode ser futura.'),
      );
    }
    if (correction && (reason == null || reason.trim().isEmpty)) {
      return const ErrorResult(
        ValidationFailure('Informe o motivo da correção.'),
      );
    }
    if (![
      'administered',
      'notAdministered',
      'postponed',
      'cancelled',
    ].contains(status)) {
      return const ErrorResult(
        ValidationFailure('Selecione um resultado válido.'),
      );
    }
    try {
      await _repository.register(
        occurrenceId: occurrenceId,
        status: status,
        actualAt: actualAt,
        reason: reason,
        notes: notes,
        correction: correction,
      );
      return const Success(null);
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível registrar a ocorrência.'),
      );
    }
  }
}
