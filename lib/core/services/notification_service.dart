import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// What the reminder store needs from the operating system.
abstract class ReminderNotifier {
  /// Whether the OS can deliver a notification while the app is closed.
  bool get canSchedule;

  Future<void> requestPermission();
  Future<void> schedule(int id, String title, DateTime time);
  Future<void> showNow(int id, String title);
  Future<void> cancel(int id);
}

class LocalReminderNotifier implements ReminderNotifier {
  final _plugin = FlutterLocalNotificationsPlugin();

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'reminders',
      'Reminders',
      importance: Importance.max,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
    ),
    iOS: DarwinNotificationDetails(),
    macOS: DarwinNotificationDetails(),
    linux: LinuxNotificationDetails(urgency: LinuxNotificationUrgency.critical),
    windows: WindowsNotificationDetails(),
  );

  /// Linux has no notification scheduler, so the app must be running there.
  @override
  bool get canSchedule => !Platform.isLinux;

  Future<void> init() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
        iOS: DarwinInitializationSettings(),
        macOS: DarwinInitializationSettings(),
        linux: LinuxInitializationSettings(defaultActionName: 'Open'),
        windows: WindowsInitializationSettings(
          appName: 'Omni Notes',
          appUserModelId: 'nexina.omni.notes',
          // Lets installer builds, which lack package identity, remove
          // notifications that are already showing.
          groupName: 'reminders',
          // Must match toast_activator.clsid in pubspec.yaml.
          guid: '7f0d3c1e-5b8a-4f57-9a43-2c6e1d9b4a70',
        ),
      ),
    );
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  Future<void> requestPermission() async {
    await _android?.requestNotificationsPermission();
  }

  @override
  Future<void> schedule(int id, String title, DateTime time) async {
    if (!canSchedule || !time.isAfter(DateTime.now())) return;
    final exact = await _android?.canScheduleExactNotifications() ?? true;
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: 'Omni Notes reminder',
      // A one-off instant, so UTC is enough and no zone lookup is needed.
      scheduledDate: tz.TZDateTime.from(time, tz.UTC),
      notificationDetails: _details,
      androidScheduleMode: exact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  @override
  Future<void> showNow(int id, String title) => _plugin.show(
    id: id,
    title: title,
    body: 'Omni Notes reminder',
    notificationDetails: _details,
  );

  @override
  Future<void> cancel(int id) => _plugin.cancel(id: id);
}

/// Used until the platform plugin is ready, and if it fails to start.
class SilentNotifier implements ReminderNotifier {
  @override
  bool get canSchedule => false;
  @override
  Future<void> requestPermission() async {}
  @override
  Future<void> schedule(int id, String title, DateTime time) async {}
  @override
  Future<void> showNow(int id, String title) async {
    debugPrint('Reminder due, but notifications are unavailable: $title');
  }

  @override
  Future<void> cancel(int id) async {}
}

/// The platform notifier, or a silent one if notifications cannot start.
Future<ReminderNotifier> createNotifier() async {
  final notifier = LocalReminderNotifier();
  try {
    await notifier.init();
    return notifier;
  } catch (e) {
    debugPrint('Notifications unavailable: $e');
    return SilentNotifier();
  }
}
