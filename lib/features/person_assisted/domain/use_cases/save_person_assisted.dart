import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../entities/person_assisted.dart';
import '../repositories/person_assisted_repository.dart';

class SavePersonAssisted {
  const SavePersonAssisted(this._repository);

  final PersonAssistedRepository _repository;

  Future<Result<PersonAssisted>> call(PersonAssisted person) async {
    final name = person.name.trim();
    if (name.length < 2) {
      return const ErrorResult(
        ValidationFailure('Informe um nome com pelo menos duas letras.'),
      );
    }

    try {
      final normalized = PersonAssisted(
        id: person.id,
        name: name,
        birthDate: person.birthDate,
        notes: person.notes?.trim(),
        createdAt: person.createdAt,
        updatedAt: DateTime.now().toUtc(),
      );
      await _repository.save(normalized);
      return Success(normalized);
    } on Object {
      return const ErrorResult(
        PersistenceFailure('Não foi possível salvar os dados locais.'),
      );
    }
  }
}
