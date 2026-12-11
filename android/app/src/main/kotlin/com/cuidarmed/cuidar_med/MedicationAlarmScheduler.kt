package com.cuidarmed.cuidar_med

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build

object MedicationAlarmScheduler {
    private const val preferencesName = "cuidarmed_alarm_ids"
    private const val alarmIdsKey = "alarm_ids"

    fun schedule(
        context: Context,
        id: Int,
        title: String,
        triggerAt: Long,
        recurrence: String,
        weekday: Int?
    ) {
        val alarmManager = context.getSystemService(AlarmManager::class.java)
        val intent = alarmIntent(context, id, title, recurrence, weekday)
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            alarmManager.setExactAndAllowWhileIdle(
                AlarmManager.RTC_WAKEUP,
                triggerAt,
                pendingIntent
            )
        } else {
            alarmManager.setExact(
                AlarmManager.RTC_WAKEUP,
                triggerAt,
                pendingIntent
            )
        }
        rememberId(context, id)
    }

    fun cancel(context: Context, id: Int) {
        val alarmManager = context.getSystemService(AlarmManager::class.java)
        val intent = alarmIntent(context, id, "", "once", null)
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_NO_CREATE or PendingIntent.FLAG_IMMUTABLE
        )
        if (pendingIntent != null) {
            alarmManager.cancel(pendingIntent)
            pendingIntent.cancel()
        }
        forgetId(context, id)
    }

    fun cancelAll(context: Context) {
        val preferences = context.getSharedPreferences(
            preferencesName,
            Context.MODE_PRIVATE
        )
        val ids = preferences.getStringSet(alarmIdsKey, emptySet())
            ?.toList()
            ?: emptyList()
        ids.forEach { cancel(context, it.toInt()) }
        preferences.edit().remove(alarmIdsKey).apply()
    }

    private fun alarmIntent(
        context: Context,
        id: Int,
        title: String,
        recurrence: String,
        weekday: Int?
    ): Intent {
        return Intent(context, MedicationAlarmReceiver::class.java).apply {
            putExtra(MedicationAlarmReceiver.EXTRA_ID, id)
            putExtra(MedicationAlarmReceiver.EXTRA_TITLE, title)
            putExtra(MedicationAlarmReceiver.EXTRA_RECURRENCE, recurrence)
            putExtra(MedicationAlarmReceiver.EXTRA_WEEKDAY, weekday ?: -1)
        }
    }

    private fun rememberId(context: Context, id: Int) {
        val preferences = context.getSharedPreferences(
            preferencesName,
            Context.MODE_PRIVATE
        )
        val ids = preferences.getStringSet(alarmIdsKey, emptySet())
            ?.toMutableSet()
            ?: mutableSetOf()
        ids.add(id.toString())
        preferences.edit().putStringSet(alarmIdsKey, ids).apply()
    }

    private fun forgetId(context: Context, id: Int) {
        val preferences = context.getSharedPreferences(
            preferencesName,
            Context.MODE_PRIVATE
        )
        val ids = preferences.getStringSet(alarmIdsKey, emptySet())
            ?.toMutableSet()
            ?: mutableSetOf()
        ids.remove(id.toString())
        preferences.edit().putStringSet(alarmIdsKey, ids).apply()
    }
}
