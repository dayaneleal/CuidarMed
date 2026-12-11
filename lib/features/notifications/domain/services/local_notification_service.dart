abstract class LocalNotificationService {
  Future<void> initialize();

  Future<bool> canScheduleExactAlarms();

  Future<bool> ensureExactAlarmPermission();

  Future<void> scheduleMedication({
    required int id,
    required String title,
    required DateTime scheduledAt,
    required String recurrence,
    int? weekday,
  });

  Future<void> cancel(int id);

  Future<void> cancelAll();
}
