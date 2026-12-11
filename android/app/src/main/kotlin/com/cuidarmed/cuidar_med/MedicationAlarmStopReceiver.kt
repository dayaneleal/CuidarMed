package com.cuidarmed.cuidar_med

import android.app.NotificationManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

class MedicationAlarmStopReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        MedicationAlarmController.stop()
        val id = intent.getIntExtra(MedicationAlarmReceiver.EXTRA_ID, -1)
        if (id >= 0) {
            context.getSystemService(NotificationManager::class.java)
                .cancel(id)
        }
    }
}
