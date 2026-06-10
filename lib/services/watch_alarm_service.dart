import 'package:flutter/services.dart';

class WatchAlarmService {
  static const _channel = MethodChannel('steak_timer/watch_alarm');

  static const int _flipAlarmCode = 1001;

  static Future<void> scheduleFlipAlarm(DateTime at) async {
    try {
      await _channel.invokeMethod<void>('scheduleVibrationAlarm', {
        'requestCode': _flipAlarmCode,
        'triggerAtMillis': at.millisecondsSinceEpoch,
      });
    } on PlatformException {
      // The visual timer should keep running even if the native alarm is denied.
    }
  }

  static Future<void> cancelFlipAlarm() async {
    try {
      await _channel.invokeMethod<void>('cancelVibrationAlarm', {
        'requestCode': _flipAlarmCode,
      });
    } on PlatformException {
      // Best-effort cleanup only.
    }
  }
}
