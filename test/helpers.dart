import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omni_notes/core/di/injection_container.dart' as di;
import 'package:omni_notes/core/router/app_router.dart';
import 'package:omni_notes/core/services/notification_service.dart';
import 'package:omni_notes/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeNotifier implements ReminderNotifier {
  FakeNotifier({this.canSchedule = true});

  @override
  final bool canSchedule;
  final log = <String>[];

  @override
  Future<void> requestPermission() async {}
  @override
  Future<void> schedule(int id, String title, DateTime time) async =>
      log.add('schedule $id $title');
  @override
  Future<void> showNow(int id, String title) async =>
      log.add('show $id $title');
  @override
  Future<void> cancel(int id) async => log.add('cancel $id');
}

/// Sets up dependencies over the given saved data.
Future<FakeNotifier> setUpApp({
  Map<String, Object> saved = const {},
  bool canSchedule = true,
}) async {
  SharedPreferences.setMockInitialValues(saved);
  await di.getIt.reset();
  final notifier = FakeNotifier(canSchedule: canSchedule);
  await di.init(notifier: notifier);
  return notifier;
}

/// Starts the app at the home page, in the desktop layout of the test window.
Future<void> openApp(WidgetTester tester) async {
  AppRouter.router.go('/');
  await tester.pumpWidget(const App());
  await tester.pumpAndSettle();
}

/// Removes the app so its timers are cancelled before the test ends.
Future<void> closeApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpAndSettle();
}
