import '../entities/person_assisted.dart';

abstract class PersonAssistedRepository {
  Future<PersonAssisted?> getCurrent();

  Future<void> save(PersonAssisted person);
}
