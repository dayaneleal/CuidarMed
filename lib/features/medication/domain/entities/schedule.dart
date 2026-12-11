class MedicationSchedule {
  const MedicationSchedule({
    required this.id,
    required this.medicationId,
    required this.time,
    required this.frequency,
    required this.startDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.daysOfWeek,
    this.intervalHours,
    this.endDate,
  });

  final String id;
  final String medicationId;
  final String time;
  final String frequency;
  final List<int>? daysOfWeek;
  final int? intervalHours;
  final DateTime startDate;
  final DateTime? endDate;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
}
