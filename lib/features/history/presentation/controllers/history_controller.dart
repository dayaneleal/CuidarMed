import 'package:flutter/foundation.dart';

import '../../domain/entities/history_entry.dart';
import '../../domain/repositories/history_repository.dart';

class HistoryController extends ChangeNotifier {
  HistoryController(this._repository);

  final HistoryRepository _repository;

  String filter = 'Todas';
  bool isLoading = true;
  List<HistoryEntry> entries = [];
  String? errorMessage;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    try {
      entries = await _repository.list(kind: filter);
      errorMessage = null;
    } on Object {
      errorMessage = 'Não foi possível carregar o histórico.';
    }
    isLoading = false;
    notifyListeners();
  }

  void selectFilter(String value) {
    filter = value;
    load();
  }
}
