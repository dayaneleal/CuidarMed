package com.cuidarmed.cuidar_med

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.core.app.NotificationCompat
import java.util.Calendar

class MedicationAlarmReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val id = intent.getIntExtra(EXTRA_ID, -1)
        val title = intent.getStringExtra(EXTRA_TITLE) ?: "Medicamento"
        val recurrence = intent.getStringExtra(EXTRA_RECURRENCE) ?: "once"
        val weekday = intent.getIntExtra(EXTRA_WEEKDAY, -1)
        if (id < 0) {
            return
        }

        val notificationManager =
            context.getSystemService(NotificationManager::class.java)
        createChannel(notificationManager)

        val launchIntent = Intent(context, MedicationAlarmActivity::class.java)
            .putExtra(EXTRA_ID, id)
            .putExtra(EXTRA_TITLE, title)
            .addFlags(
                Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP
            )
        val launchPendingIntent = PendingIntent.getActivity(
            context,
            id,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val stopIntent = Intent(context, MedicationAlarmStopReceiver::class.java)
            .putExtra(EXTRA_ID, id)
        val stopPendingIntent = PendingIntent.getBroadcast(
            context,
            id + STOP_REQUEST_CODE_OFFSET,
            stopIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle("Hora do medicamento")
            .setContentText(title)
            .setCategory(NotificationCompat.CATEGORY_ALARM)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setContentIntent(launchPendingIntent)
            .setFullScreenIntent(launchPendingIntent, true)
            .addAction(
                R.mipmap.ic_launcher,
                "Parar alarme",
                stopPendingIntent
            )
            .setAutoCancel(true)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setSound(null)
            .setVibrate(null)
            .build()
        notificationManager.notify(id, notification)

        MedicationAlarmController.start(context)
        scheduleNext(context, id, title, recurrence, weekday)
    }

    private fun createChannel(notificationManager: NotificationManager) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Alarmes de medicamentos",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Alarmes locais para doses programadas"
                setSound(null, null)
                enableVibration(false)
            }
            notificationManager.createNotificationChannel(channel)
        }
    }

    private fun scheduleNext(
        context: Context,
        id: Int,
        title: String,
        recurrence: String,
        weekday: Int
    ) {
        if (recurrence == "once") {
            MedicationAlarmScheduler.cancel(context, id)
            return
        }
        val calendar = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
        }
        if (recurrence == "weekly" && weekday > 0) {
            while (calendar.get(Calendar.DAY_OF_WEEK) !=
                weekdayToCalendarDay(weekday)
            ) {
                calendar.add(Calendar.DAY_OF_YEAR, 1)
            }
        }
        MedicationAlarmScheduler.schedule(
            context,
            id,
            title,
            calendar.timeInMillis,
            recurrence,
            if (weekday > 0) weekday else null
        )
    }

    private fun weekdayToCalendarDay(weekday: Int): Int {
        return when (weekday) {
            7 -> Calendar.SUNDAY
            else -> weekday + 1
        }
    }

    companion object {
        const val EXTRA_ID = "id"
        const val EXTRA_TITLE = "title"
        const val EXTRA_RECURRENCE = "recurrence"
        const val EXTRA_WEEKDAY = "weekday"
        private const val CHANNEL_ID = "medication_alarm_native_v1"
        private const val STOP_REQUEST_CODE_OFFSET = 100_000
    }
}
