class MedicationOccurrence {
  const MedicationOccurrence({
    required this.id,
    required this.scheduleId,
    required this.medicationId,
    required this.medicationName,
    required this.plannedAt,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.actualAt,
    this.reason,
    this.notes,
  });

  final String id;
  final String scheduleId;
  final String medicationId;
  final String medicationName;
  final DateTime plannedAt;
  final String status;
  final DateTime? actualAt;
  final String? reason;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isPending => status == 'pending';
}
