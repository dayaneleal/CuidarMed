import '../entities/medication_catalog_item.dart';
import '../services/medication_catalog_service.dart';

class SearchMedicationCatalog {
  const SearchMedicationCatalog(this._service);

  static const List<String> commonForms = [
    'Comprimido',
    'Cápsula',
    'Gotas',
    'Solução oral',
    'Suspensão oral',
    'Xarope',
    'Injetável',
    'Pomada',
    'Creme',
    'Spray',
    'Adesivo',
  ];

  static const List<String> commonStrengths = [
    '5 mg',
    '10 mg',
    '20 mg',
    '25 mg',
    '50 mg',
    '100 mg',
    '500 mg',
    '1 g',
    '25 mcg',
    '50 mcg',
  ];

  final MedicationCatalogService _service;

  List<MedicationCatalogItem> searchLocal(String query) {
    return _service.searchLocal(query);
  }

  Future<List<MedicationCatalogItem>> call(String query) {
    return _service.search(query);
  }
}
