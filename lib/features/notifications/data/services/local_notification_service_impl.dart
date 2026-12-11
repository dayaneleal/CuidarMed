import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/services/local_notification_service.dart';

class LocalNotificationServiceImpl implements LocalNotificationService {
  LocalNotificationServiceImpl(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  static const _channel = MethodChannel('cuidarmed/notifications');
  static const _channelId = 'medication_reminders_v3';

  @override
  Future<void> initialize() async {
    tz_data.initializeTimeZones();
    final timeZoneName = defaultTargetPlatform == TargetPlatform.android
        ? await _channel.invokeMethod<String>('getTimeZoneName')
        : null;
    try {
      tz.setLocalLocation(
        tz.getLocation(timeZoneName ?? 'UTC'),
      );
    } on Object {
      tz.setLocalLocation(tz.getLocation('UTC'));
    }
    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _plugin.initialize(initializationSettings);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
          AndroidNotificationChannel(
            _channelId,
            'Alarmes de medicamentos',
            description: 'Alarmes locais para doses programadas',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            vibrationPattern: Int64List.fromList(
              const [0, 500, 250, 500, 250, 800],
            ),
            enableLights: true,
          ),
        );
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  @override
  Future<bool> canScheduleExactAlarms() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return true;
    }
    return await _channel.invokeMethod<bool>('canScheduleExactAlarms') ?? true;
  }

  @override
  Future<bool> ensureExactAlarmPermission() async {
    if (await canScheduleExactAlarms()) {
      return true;
    }
    return await _channel.invokeMethod<bool>('requestExactAlarmPermission') ??
        false;
  }

  @override
  Future<void> scheduleMedication({
    required int id,
    required String title,
    required DateTime scheduledAt,
    required String recurrence,
    int? weekday,
  }) async {
    if (!await ensureExactAlarmPermission()) {
      throw const NotificationPermissionException();
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      final triggerAt = scheduledAt.toUtc().millisecondsSinceEpoch;
      await _channel.invokeMethod<void>('scheduleMedicationAlarm', {
        'id': id,
        'title': title,
        'triggerAt': triggerAt,
        'recurrence': recurrence,
        'weekday': weekday,
      });
      return;
    }
    final now = tz.TZDateTime.now(tz.local);
    var next = tz.TZDateTime(
      tz.local,
      scheduledAt.year,
      scheduledAt.month,
      scheduledAt.day,
      scheduledAt.hour,
      scheduledAt.minute,
    );
    if (recurrence == 'weekly' && weekday != null) {
      while (next.weekday != weekday || next.isBefore(now)) {
        next = next.add(const Duration(days: 1));
      }
    } else if (next.isBefore(now)) {
      next = next.add(const Duration(days: 1));
    }
    final components = recurrence == 'weekly'
        ? DateTimeComponents.dayOfWeekAndTime
        : recurrence == 'daily'
            ? DateTimeComponents.time
            : null;
    await _plugin.zonedSchedule(
      id,
      'Hora do medicamento',
      title,
      next,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'Alarmes de medicamentos',
          channelDescription: 'Alarmes locais para doses programadas',
          importance: Importance.max,
          priority: Priority.max,
          playSound: true,
          enableVibration: true,
          fullScreenIntent: true,
          category: AndroidNotificationCategory.alarm,
          audioAttributesUsage: AudioAttributesUsage.alarm,
          visibility: NotificationVisibility.public,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: components,
    );
  }

  @override
  Future<void> cancel(int id) {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return _channel.invokeMethod<void>('cancelMedicationAlarm', {'id': id});
    }
    return _plugin.cancel(id);
  }

  @override
  Future<void> cancelAll() {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return _channel.invokeMethod<void>('cancelAllMedicationAlarms');
    }
    return _plugin.cancelAll();
  }
}

class NotificationPermissionException implements Exception {
  const NotificationPermissionException();
}
