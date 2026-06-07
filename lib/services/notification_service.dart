import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'prayer_time_service.dart';

class NotificationService extends GetxService {
  late final FlutterLocalNotificationsPlugin _localNotifications;
  final PrayerTimeService _prayerTimeService = Get.find<PrayerTimeService>();

  Future<NotificationService> init() async {
    _localNotifications = FlutterLocalNotificationsPlugin();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(settings: initSettings);
    return this;
  }

  Future<void> showPrayerNotification(String prayerName) async {
    final androidDetails = AndroidNotificationDetails(
      'prayer_channel',
      'Prayer Times',
      channelDescription: 'Notifications for prayer times',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      id: prayerName.hashCode,
      title: '$prayerName Time',
      body: 'It is time for $prayerName prayer.',
      notificationDetails: details,
    );
  }

  Future<void> cancelPrayerNotifications() async {
    final prayers = ['Fajr', 'Sunrise', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    for (final prayer in prayers) {
      await _localNotifications.cancel(id: prayer.hashCode);
    }
  }

  Future<void> showDailyAyahNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'daily_channel',
      'Daily Reminders',
      channelDescription: 'Daily ayah and hadith notifications',
      importance: Importance.defaultImportance,
    );

    const iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      id: 1001,
      title: 'Daily Ayah',
      body: 'Read your daily ayah from the Quran.',
      notificationDetails: details,
    );
  }

  Future<void> showDailyHadithNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'daily_channel',
      'Daily Reminders',
      channelDescription: 'Daily ayah and hadith notifications',
      importance: Importance.defaultImportance,
    );

    const iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      id: 1002,
      title: 'Daily Hadith',
      body: 'Read your daily hadith reminder.',
      notificationDetails: details,
    );
  }

  Future<void> showGoalReminder(String title) async {
    final androidDetails = AndroidNotificationDetails(
      'goals_channel',
      'Goal Reminders',
      channelDescription: 'Reminders for your goals',
      importance: Importance.defaultImportance,
    );

    const iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      id: title.hashCode,
      title: 'Goal Reminder',
      body: title,
      notificationDetails: details,
    );
  }

  Future<void> showLocalNotification({
    String? title,
    String? body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'general_channel',
      'General Notifications',
      channelDescription: 'General app notifications',
      importance: Importance.defaultImportance,
    );

    const iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: title,
      body: body,
      notificationDetails: details,
      payload: payload,
    );
  }

  Future<void> cancelAll() async {
    await _localNotifications.cancelAll();
  }

  Future<void> updateFcmToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        print("FCM Token: $token");
      }
    } catch (e) {
      print("Error updating FCM token: $e");
    }
  }
}
