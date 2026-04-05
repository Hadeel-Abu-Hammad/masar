import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/services.dart';


class NotificationService {
  static final NotificationService instance = NotificationService.internal();
  factory NotificationService() => instance;
  NotificationService.internal();

  final FlutterLocalNotificationsPlugin notifications =
  FlutterLocalNotificationsPlugin();


  Future<void> init() async {
    tz.initializeTimeZones();
    final String timeZoneName = await getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneName));

    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
    DarwinInitializationSettings();
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await notifications.initialize(settings: settings);
  }


  Future<String> getLocalTimezone() async {
    return 'Asia/Amman';
  }


  Future<void> showPendingNotificationsWithTime() async {
    List<PendingNotificationRequest> pendingRequests =
    await notifications.pendingNotificationRequests();
    for (var request in pendingRequests) {
      // استخراج الوقت من الـ payload
      String? payload = request.payload;
      DateTime? scheduledTime;
      if (payload != null && payload.isNotEmpty) {
        scheduledTime = DateTime.tryParse(payload);
      }
      print('ID: ${request.id}, Title: ${request.title}, Scheduled for: $scheduledTime');
    }


    Future<void> scheduleReminder({
      required int id,
      required String title,
      required String body,
      required DateTime scheduledDate,
    }) async {
      final tz.TZDateTime tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

      if (tzScheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
        print("Scheduled time is in the past. Notification not scheduled.");
        return;
      }

      const NotificationDetails notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'reminder_channel',
          'Booking Reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentSound: true,
          presentBadge: true,
        ),
      );
      try {
        await notifications.zonedSchedule(
          id: id,
          title: title,
          body: body,
          scheduledDate: tzScheduledDate,
          notificationDetails: notificationDetails,
          payload: scheduledDate.toIso8601String(),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        );
        print("✅ Notification scheduled with EXACT mode.");
        return;
      } catch (e) {
        print("⚠️ Exact scheduling failed: $e. Falling back to inexact mode.");
      }

      await notifications.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: tzScheduledDate,
        notificationDetails: notificationDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      print("✅ Notification scheduled with INEXACT mode.");
    }
  }


  Future<void> scheduleReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    final tz.TZDateTime tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

    if (tzScheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
      print("Scheduled time is in the past. Notification not scheduled.");
      return;
    }

    const NotificationDetails notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        'reminder_channel',
        'Booking Reminders',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
        presentBadge: true,
      ),
    );
      try {
        await notifications.zonedSchedule(
          id: id,
          title: title,
          body: body,
          scheduledDate: tzScheduledDate,
          notificationDetails: notificationDetails,
          payload: scheduledDate.toIso8601String(),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        );
        print("✅ Notification scheduled with EXACT mode.");
        return;
      } catch (e) {
        print("⚠️ Exact scheduling failed: $e. Falling back to inexact mode.");
      }

    await notifications.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: tzScheduledDate,
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
    print("✅ Notification scheduled with INEXACT mode.");
  }
}