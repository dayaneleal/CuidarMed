class MedicationCatalogItem {
  const MedicationCatalogItem({
    required this.name,
    required this.strengths,
    required this.forms,
  });

  final String name;
  final List<String> strengths;
  final List<String> forms;
}
