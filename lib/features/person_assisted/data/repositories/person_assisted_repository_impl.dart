import 'package:drift/drift.dart';

import '../../../settings/data/database/app_database.dart';
import '../../domain/entities/person_assisted.dart';
import '../../domain/repositories/person_assisted_repository.dart';

class PersonAssistedRepositoryImpl implements PersonAssistedRepository {
  const PersonAssistedRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<PersonAssisted?> getCurrent() async {
    final row = await (_database.select(_database.personsAssisted)..limit(1))
        .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<void> save(PersonAssisted person) async {
    await _database.into(_database.personsAssisted).insertOnConflictUpdate(
          PersonsAssistedCompanion.insert(
            id: person.id,
            name: person.name,
            birthDate: Value(person.birthDate),
            notes: Value(person.notes),
            createdAt: person.createdAt,
            updatedAt: person.updatedAt,
          ),
        );
  }

  PersonAssisted _toDomain(PersonAssistedRow row) {
    return PersonAssisted(
      id: row.id,
      name: row.name,
      birthDate: row.birthDate,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
