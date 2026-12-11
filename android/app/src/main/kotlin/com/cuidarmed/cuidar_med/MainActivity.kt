package com.cuidarmed.cuidar_med

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Intent
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.TimeZone

class MainActivity: FlutterActivity() {
    private val channelName = "cuidarmed/notifications"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getTimeZoneName" -> result.success(TimeZone.getDefault().id)
                "canScheduleExactAlarms" -> {
                    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
                        result.success(true)
                    } else {
                        val alarmManager = getSystemService(AlarmManager::class.java)
                        result.success(alarmManager.canScheduleExactAlarms())
                    }
                }
                "requestExactAlarmPermission" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        val alarmManager = getSystemService(AlarmManager::class.java)
                        if (!alarmManager.canScheduleExactAlarms()) {
                            startActivity(
                                Intent(
                                    Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM
                                )
                            )
                            result.success(false)
                            return@setMethodCallHandler
                        }
                    }
                    result.success(true)
                }
                "scheduleMedicationAlarm" -> {
                    val id = call.argument<Int>("id") ?: -1
                    val title = call.argument<String>("title") ?: "Medicamento"
                    val triggerAt = call.argument<Long>("triggerAt") ?: 0L
                    val recurrence = call.argument<String>("recurrence") ?: "once"
                    val weekday = call.argument<Int>("weekday")
                    if (id < 0 || triggerAt <= 0L) {
                        result.error(
                            "INVALID_ARGUMENT",
                            "Alarme inválido.",
                            null
                        )
                        return@setMethodCallHandler
                    }
                    MedicationAlarmScheduler.schedule(
                        context,
                        id,
                        title,
                        triggerAt,
                        recurrence,
                        weekday
                    )
                    result.success(true)
                }
                "cancelMedicationAlarm" -> {
                    val id = call.argument<Int>("id") ?: -1
                    MedicationAlarmScheduler.cancel(context, id)
                    result.success(true)
                }
                "cancelAllMedicationAlarms" -> {
                    MedicationAlarmScheduler.cancelAll(context)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }
}
