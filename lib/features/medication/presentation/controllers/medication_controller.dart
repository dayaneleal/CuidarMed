import 'package:flutter/foundation.dart';

import '../../../../core/result/result.dart';
import '../../domain/entities/medication.dart';
import '../../domain/use_cases/load_medications.dart';

class MedicationController extends ChangeNotifier {
  MedicationController(this._loadMedications);

  final LoadMedications _loadMedications;

  bool isLoading = true;
  bool activeOnly = true;
  List<Medication> medications = [];
  String? errorMessage;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    final result = await _loadMedications(activeOnly: activeOnly);
    if (result is Success<List<Medication>>) {
      medications = result.value;
      errorMessage = null;
    } else if (result is ErrorResult<List<Medication>>) {
      errorMessage = result.failure.message;
    }
    isLoading = false;
    notifyListeners();
  }

  void setActiveOnly(bool value) {
    activeOnly = value;
    load();
  }
}
