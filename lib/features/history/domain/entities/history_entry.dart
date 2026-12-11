class HistoryEntry {
  const HistoryEntry({
    required this.id,
    required this.kind,
    required this.title,
    required this.description,
    required this.recordedAt,
    required this.actor,
  });

  final String id;
  final String kind;
  final String title;
  final String description;
  final DateTime recordedAt;
  final String actor;
}
