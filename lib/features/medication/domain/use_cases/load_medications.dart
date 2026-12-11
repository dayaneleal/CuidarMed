import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/medication.dart';
import '../repositories/medication_repository.dart';

class LoadMedications {
  const LoadMedications(this._repository);

  final MedicationRepository _repository;

  Future<Result<List<Medication>>> call({bool activeOnly = false}) async {
    try {
      return Success(await _repository.list(activeOnly: activeOnly));
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível carregar os medicamentos.'),
      );
    }
  }
}
