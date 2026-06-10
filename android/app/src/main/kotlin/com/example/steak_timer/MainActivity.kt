package com.example.steak_timer

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.view.MotionEvent
import com.samsung.wearable_rotary.WearableRotaryPlugin
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val watchAlarmChannel = "steak_timer/watch_alarm"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            watchAlarmChannel,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "scheduleVibrationAlarm" -> {
                    val requestCode = call.argument<Int>("requestCode")
                    val triggerAtMillis = call.argument<Long>("triggerAtMillis")

                    if (requestCode == null || triggerAtMillis == null) {
                        result.error("invalid_args", "Missing alarm arguments.", null)
                        return@setMethodCallHandler
                    }

                    scheduleVibrationAlarm(requestCode, triggerAtMillis)
                    result.success(null)
                }

                "cancelVibrationAlarm" -> {
                    val requestCode = call.argument<Int>("requestCode")

                    if (requestCode == null) {
                        result.error("invalid_args", "Missing requestCode.", null)
                        return@setMethodCallHandler
                    }

                    cancelVibrationAlarm(requestCode)
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
    }

    override fun onGenericMotionEvent(event: MotionEvent?): Boolean {
        return when {
            WearableRotaryPlugin.onGenericMotionEvent(event) -> true
            else -> super.onGenericMotionEvent(event)
        }
    }

    private fun scheduleVibrationAlarm(requestCode: Int, triggerAtMillis: Long) {
        val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val operation = vibrationPendingIntent(requestCode)
        val showIntent = PendingIntent.getActivity(
            this,
            requestCode,
            Intent(this, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        alarmManager.setAlarmClock(
            AlarmManager.AlarmClockInfo(triggerAtMillis, showIntent),
            operation,
        )
    }

    private fun cancelVibrationAlarm(requestCode: Int) {
        val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarmManager.cancel(vibrationPendingIntent(requestCode))
    }

    private fun vibrationPendingIntent(requestCode: Int): PendingIntent {
        return PendingIntent.getBroadcast(
            this,
            requestCode,
            Intent(this, TimerAlarmReceiver::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
