import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omni_notes/core/di/injection_container.dart' as di;
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_bloc.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_event.dart';

import 'helpers.dart';

void main() {
  final future = DateTime(2099, 1, 1, 10, 30);

  Future<ReminderBloc> open() async {
    final bloc = di.getIt<ReminderBloc>()..add(const LoadRemindersEvent());
    addTearDown(bloc.close);
    await pumpEventQueue();
    return bloc;
  }

  test('adding schedules and deleting cancels the same id', () async {
    final notifier = await setUpApp();
    final bloc = await open();

    bloc
      ..add(AddReminderEvent(future))
      ..add(AddReminderEvent(future))
      ..add(const DeleteReminderEvent(1));
    await pumpEventQueue();

    expect(notifier.log, [
      'schedule 1 New Reminder',
      'schedule 2 New Reminder',
      'cancel 1',
    ]);
    expect(bloc.state.reminders.single.id, 2);
  });

  test('reminders survive a restart and are scheduled again', () async {
    final notifier = await setUpApp();
    final first = await open();
    first
      ..add(AddReminderEvent(future))
      ..add(const RenameReminderEvent(1, 'Call'));
    await pumpEventQueue();

    notifier.log.clear();
    final second = await open();

    expect(second.state.reminders.single.time, future);
    expect(notifier.log, ['schedule 1 Call']);
  });

  test('old saved data without ids still loads', () async {
    await setUpApp(
      saved: {
        'remList': jsonEncode([
          ['Old', '01 Jan 2099, 10:30 AM', '1'],
          ['Off', '01 Jan 2020, 10:30 AM', '0'],
        ]),
      },
    );
    final bloc = await open();

    expect(bloc.state.reminders.map((r) => r.id), [1, 2]);
    expect(bloc.state.reminders.map((r) => r.active), [true, false]);
  });

  test('without an OS scheduler the app shows due reminders once', () async {
    final notifier = await setUpApp(canSchedule: false);
    final bloc = await open();
    bloc
      ..add(AddReminderEvent(future))
      ..add(CheckDueRemindersEvent(future))
      ..add(CheckDueRemindersEvent(future));
    await pumpEventQueue();

    expect(notifier.log.where((l) => l.startsWith('show')), [
      'show 1 New Reminder',
    ]);
    expect(bloc.state.reminders.single.active, false);
  });
}
