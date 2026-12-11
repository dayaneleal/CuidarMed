import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/person_assisted.dart';
import '../repositories/person_assisted_repository.dart';

class LoadPersonAssisted {
  const LoadPersonAssisted(this._repository);

  final PersonAssistedRepository _repository;

  Future<Result<PersonAssisted?>> call() async {
    try {
      return Success(await _repository.getCurrent());
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível carregar os dados locais.'),
      );
    }
  }
}
