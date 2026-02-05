import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import '../models/alarm.dart';
import '../content/quips.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      requestCriticalPermission: true,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Request permissions on iOS
    await _notifications
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
          critical: true,
        );

    // Request permissions on Android 13+
    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - navigate to alarm screen
    // This would typically use a navigation service or callback
    print('Notification tapped: ${response.payload}');
  }

  Future<void> scheduleAlarm(Alarm alarm) async {
    await cancelAlarm(alarm);

    if (!alarm.isEnabled) return;

    final androidDetails = AndroidNotificationDetails(
      'alarm_channel',
      'Alarms',
      channelDescription: 'Alarm notifications',
      importance: Importance.max,
      priority: Priority.max,
      fullScreenIntent: true,
      category: AndroidNotificationCategory.alarm,
      sound: RawResourceAndroidNotificationSound(alarm.soundName),
      playSound: true,
      enableVibration: true,
      ongoing: true,
      autoCancel: false,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      interruptionLevel: InterruptionLevel.timeSensitive,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final scheduledTime = _nextAlarmTime(alarm);
    final tzScheduledTime = tz.TZDateTime.from(scheduledTime, tz.local);

    if (alarm.repeatDays.isEmpty) {
      // One-time alarm
      await _notifications.zonedSchedule(
        alarm.id.hashCode,
        'REVEILLE',
        Quips.randomAlarmNotification(),
        tzScheduledTime,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: alarm.id,
      );
    } else {
      // Repeating alarm - schedule for each day
      for (final day in alarm.repeatDays) {
        final notificationId = '${alarm.id}-$day'.hashCode;
        
        await _notifications.zonedSchedule(
          notificationId,
          'REVEILLE',
          Quips.randomAlarmNotification(),
          _nextWeekdayTime(alarm, day),
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
          payload: alarm.id,
        );
      }
    }
  }

  Future<void> cancelAlarm(Alarm alarm) async {
    await _notifications.cancel(alarm.id.hashCode);
    
    // Cancel day-specific notifications
    for (int day = 0; day < 7; day++) {
      await _notifications.cancel('${alarm.id}-$day'.hashCode);
    }
  }

  Future<void> scheduleSnooze(Alarm alarm, {int minutes = 9}) async {
    final androidDetails = AndroidNotificationDetails(
      'alarm_channel',
      'Alarms',
      channelDescription: 'Alarm notifications',
      importance: Importance.max,
      priority: Priority.max,
      fullScreenIntent: true,
      category: AndroidNotificationCategory.alarm,
      sound: RawResourceAndroidNotificationSound(alarm.soundName),
      playSound: true,
      enableVibration: true,
      ongoing: true,
      autoCancel: false,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      interruptionLevel: InterruptionLevel.timeSensitive,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final snoozeTime = DateTime.now().add(Duration(minutes: minutes));
    final tzSnoozeTime = tz.TZDateTime.from(snoozeTime, tz.local);

    await _notifications.zonedSchedule(
      '${alarm.id}-snooze'.hashCode,
      'REVEILLE - SNOOZE OVER',
      Quips.randomSnoozeRoast(),
      tzSnoozeTime,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: alarm.id,
    );
  }

  Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }

  DateTime _nextAlarmTime(Alarm alarm) {
    final now = DateTime.now();
    var alarmTime = DateTime(now.year, now.month, now.day, alarm.hour, alarm.minute);

    if (alarmTime.isBefore(now)) {
      alarmTime = alarmTime.add(const Duration(days: 1));
    }

    return alarmTime;
  }

  tz.TZDateTime _nextWeekdayTime(Alarm alarm, int targetWeekday) {
    final now = DateTime.now();
    var date = DateTime(now.year, now.month, now.day, alarm.hour, alarm.minute);

    // Convert to Sunday = 0 format
    while (date.weekday % 7 != targetWeekday || date.isBefore(now)) {
      date = date.add(const Duration(days: 1));
    }

    return tz.TZDateTime.from(date, tz.local);
  }
}
