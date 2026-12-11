package com.cuidarmed.cuidar_med

import android.app.Activity
import android.app.NotificationManager
import android.os.Build
import android.os.Bundle
import android.view.Gravity
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

class MedicationAlarmActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
            )
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)

        val title = intent.getStringExtra(
            MedicationAlarmReceiver.EXTRA_TITLE
        ) ?: "Medicamento"
        val id = intent.getIntExtra(MedicationAlarmReceiver.EXTRA_ID, -1)

        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(64, 64, 64, 64)
            setBackgroundColor(0xFFFFFFFF.toInt())
        }
        val heading = TextView(this).apply {
            text = "Hora do medicamento"
            textSize = 24f
            setTextColor(0xFF006875.toInt())
            gravity = Gravity.CENTER
        }
        val medication = TextView(this).apply {
            text = title
            textSize = 22f
            setTextColor(0xFF0E1E21.toInt())
            gravity = Gravity.CENTER
            setPadding(0, 24, 0, 40)
        }
        val stopButton = Button(this).apply {
            text = "Parar alarme"
            textSize = 18f
            setOnClickListener {
                stopAlarm(id)
            }
        }
        container.addView(heading)
        container.addView(medication)
        container.addView(stopButton)
        setContentView(container)
    }

    override fun onDestroy() {
        MedicationAlarmController.stop()
        super.onDestroy()
    }

    private fun stopAlarm(id: Int) {
        MedicationAlarmController.stop()
        if (id >= 0) {
            getSystemService(NotificationManager::class.java)
                .cancel(id)
        }
        finish()
    }
}
