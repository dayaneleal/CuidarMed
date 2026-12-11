import '../entities/medication_catalog_item.dart';

abstract class MedicationCatalogService {
  List<MedicationCatalogItem> searchLocal(String query);

  Future<List<MedicationCatalogItem>> search(String query);
}
