class Medication {
  const Medication({
    required this.id,
    required this.personAssistedId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.presentation,
    this.strength,
    this.form,
    this.administrationInstruction,
    this.notes,
  });

  final String id;
  final String personAssistedId;
  final String name;
  final String? presentation;
  final String? strength;
  final String? form;
  final String? administrationInstruction;
  final String? notes;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isActive => status == 'active';
}
