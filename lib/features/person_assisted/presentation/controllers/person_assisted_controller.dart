import 'package:flutter/foundation.dart';

import '../../../../core/result/result.dart';
import '../../domain/entities/person_assisted.dart';
import '../../domain/use_cases/load_person_assisted.dart';
import '../../domain/use_cases/save_person_assisted.dart';

class PersonAssistedController extends ChangeNotifier {
  PersonAssistedController({
    required LoadPersonAssisted loadPersonAssisted,
    required SavePersonAssisted savePersonAssisted,
  })  : _loadPersonAssisted = loadPersonAssisted,
        _savePersonAssisted = savePersonAssisted;

  final LoadPersonAssisted _loadPersonAssisted;
  final SavePersonAssisted _savePersonAssisted;

  bool isLoading = true;
  PersonAssisted? person;
  String? errorMessage;

  Future<void> load() async {
    final result = await _loadPersonAssisted();
    if (result is Success<PersonAssisted?>) {
      person = result.value;
      errorMessage = null;
    } else if (result is ErrorResult<PersonAssisted?>) {
      errorMessage = result.failure.message;
    }
    isLoading = false;
    notifyListeners();
  }

  Future<bool> save(PersonAssisted value) async {
    final result = await _savePersonAssisted(value);
    if (result is Success<PersonAssisted>) {
      person = result.value;
      errorMessage = null;
      notifyListeners();
      return true;
    }
    if (result is ErrorResult<PersonAssisted>) {
      errorMessage = result.failure.message;
      notifyListeners();
    }
    return false;
  }
}
