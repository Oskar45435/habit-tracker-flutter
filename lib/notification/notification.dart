import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class HabitNotifications {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();

    await _plugin.initialize(
      settings: const InitializationSettings(android: android, iOS: ios),
    );

    final androidImpl = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.requestNotificationsPermission();
  }

  static Future<void> showNotification() async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'habit_channel',
        'Напоминания о привычках',
        importance: Importance.max,
        priority: Priority.high,
        
      ),
      iOS: DarwinNotificationDetails(),
    );

    await _plugin.show(
      id: 0,
      title: 'Трекер привычек',
      body: 'Пора отметить сегодняшние привычки!',
      notificationDetails: details,
    );
  }
}