import 'package:flutter/foundation.dart';

import '../../domain/entities/occurrence.dart';
import '../../domain/repositories/occurrence_repository.dart';

class OccurrenceController extends ChangeNotifier {
  OccurrenceController(this._repository);

  final OccurrenceRepository _repository;

  DateTime selectedDate = DateTime.now();
  bool isLoading = true;
  List<MedicationOccurrence> occurrences = [];
  String? errorMessage;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    try {
      await _repository.ensureOccurrencesForDate(selectedDate);
      occurrences = await _repository.listForDate(selectedDate);
      errorMessage = null;
    } on Object {
      errorMessage = 'Não foi possível carregar a agenda.';
    }
    isLoading = false;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    selectedDate = DateTime(date.year, date.month, date.day);
    load();
  }

  int count(String status) =>
      occurrences.where((item) => item.status == status).length;
}
