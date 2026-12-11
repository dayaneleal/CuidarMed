class PersonAssisted {
  const PersonAssisted({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    this.birthDate,
    this.notes,
  });

  final String id;
  final String name;
  final DateTime? birthDate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}
