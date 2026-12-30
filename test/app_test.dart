import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omni_notes/features/notes/presentation/widget/note_item.dart';
import 'package:omni_notes/features/reminder/presentation/widget/reminder_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

Future<Object?> stored(String key) async =>
    jsonDecode((await SharedPreferences.getInstance()).getString(key)!);

Finder field(String hint) => find.byWidgetPredicate(
  (w) => w is TextField && w.decoration?.hintText == hint,
);

void main() {
  testWidgets('starts with empty lists', (tester) async {
    await setUpApp();
    await openApp(tester);

    expect(find.text('No Notes'), findsOneWidget);
    expect(find.text('Nothing To Do'), findsOneWidget);
    expect(find.text('No Reminders'), findsOneWidget);
    await closeApp(tester);
  });

  testWidgets('a new note is saved when leaving with system back', (
    tester,
  ) async {
    await setUpApp();
    await openApp(tester);

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await tester.enterText(field('Write your thoughts...'), 'Buy milk');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(NoteItem), findsOneWidget);
    final row = (await stored('notesList') as List).single as List;
    expect(row.take(2), ['New Note', 'Buy milk']);
    await closeApp(tester);
  });

  testWidgets('saved data from the previous version loads', (tester) async {
    await setUpApp(
      saved: {
        'notesList': jsonEncode([
          ['Old note', 'Body', '12 December 2021, 12:00 AM'],
        ]),
        'todoList': jsonEncode([
          ['Old task', '1'],
        ]),
        'remList': jsonEncode([
          ['Old reminder', '01 Jan 2099, 10:30 AM', '1'],
        ]),
      },
    );
    await openApp(tester);

    expect(find.text('Old note'), findsOneWidget);
    expect(find.text('Old task'), findsOneWidget);
    expect(find.text('Old reminder'), findsOneWidget);
    await closeApp(tester);
  });

  testWidgets('tasks can be added, finished and deleted', (tester) async {
    await setUpApp();
    await openApp(tester);

    await tester.tap(find.byIcon(Icons.add).at(1));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await tester.enterText(field('New Task'), 'Walk');
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(await stored('todoList'), [
      ['Walk', '1'],
    ]);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.text('Nothing To Do'), findsOneWidget);
    await closeApp(tester);
  });

  testWidgets('subtasks can be added, finished and deleted', (tester) async {
    await setUpApp(
      saved: {
        'todoList': jsonEncode([
          ['Trip', '0'],
          ['Other', '0'],
        ]),
      },
    );
    await openApp(tester);

    await tester.tap(find.byTooltip('Add subtask').first);
    await tester.pumpAndSettle();
    await tester.enterText(field('New Subtask'), 'Pack');
    await tester.tap(find.byType(Checkbox).at(1));
    await tester.pumpAndSettle();
    expect(await stored('todoList'), [
      ['Trip', '0', 'Pack', '1'],
      ['Other', '0'],
    ]);

    await tester.enterText(field('SEARCH').at(1), 'pac');
    await tester.pumpAndSettle();
    expect(find.text('Trip'), findsOneWidget);
    expect(find.text('Other'), findsNothing);

    await tester.tap(find.byTooltip('Delete subtask'));
    await tester.pumpAndSettle();
    expect(await stored('todoList'), [
      ['Trip', '0'],
      ['Other', '0'],
    ]);
    await closeApp(tester);
  });

  testWidgets('subtasks can be hidden and shown', (tester) async {
    await setUpApp(
      saved: {
        'todoList': jsonEncode([
          ['Trip', '0', 'Pack', '0'],
        ]),
      },
    );
    await openApp(tester);
    // One subtask is enough to have the arrow.
    expect(find.byTooltip('Hide subtasks'), findsOneWidget);

    await tester.tap(find.byTooltip('Add subtask'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Hide subtasks'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hide subtasks'));
    await tester.pumpAndSettle();
    expect(find.text('Pack'), findsNothing);

    await tester.enterText(field('SEARCH').at(1), 'pac');
    await tester.pumpAndSettle();
    expect(find.text('Pack'), findsOneWidget);
    await tester.enterText(field('SEARCH').at(1), '');
    await tester.pumpAndSettle();
    expect(find.text('Pack'), findsNothing);

    await tester.tap(find.byTooltip('Add subtask'));
    await tester.pumpAndSettle();
    expect(find.text('Pack'), findsOneWidget);
    expect(find.byTooltip('Delete subtask'), findsNWidgets(3));
    await closeApp(tester);
  });

  testWidgets('making the tasks taller moves reminders to a third column', (
    tester,
  ) async {
    await setUpApp();
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    await openApp(tester);

    Offset corner(String title) => tester.getBottomLeft(find.text(title));
    Future<void> drag(double dy) async {
      await tester.drag(find.byKey(const Key('tasksDivider')), Offset(0, dy));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    await tester.enterText(field('SEARCH').first, 'kept');
    final start = corner('To Do List').dy;
    await drag(60);
    expect(corner('To Do List').dy, greaterThan(start));
    expect(corner('Reminders').dx, corner('To Do List').dx);

    await drag(400);
    expect(corner('Reminders').dx, greaterThan(corner('To Do List').dx));
    expect(corner('Reminders').dy, corner('Notes').dy);

    await drag(-300);
    expect(corner('Reminders').dx, corner('To Do List').dx);
    expect(find.text('kept'), findsOneWidget);
    await closeApp(tester);
  });

  testWidgets('the notes can be dragged wider and narrower', (tester) async {
    await setUpApp();
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    await openApp(tester);

    double tasksLeft() => tester.getBottomLeft(find.text('To Do List')).dx;
    Future<void> drag(String divider, Offset by) async {
      await tester.drag(find.byKey(Key(divider)), by);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    final start = tasksLeft();
    await drag('notesDivider', const Offset(100, 0));
    expect(tasksLeft(), closeTo(start + 100, 1));
    await drag('notesDivider', const Offset(-2000, 0));
    expect(tasksLeft(), lessThan(start));

    // At most 65% of the 1240 between the margins.
    await drag('notesDivider', const Offset(2000, 0));
    expect(tasksLeft() - start, closeTo(1240 * .65 - 610, 1));

    // In three columns the others keep a usable width.
    await drag('tasksDivider', const Offset(0, 400));
    await drag('notesDivider', const Offset(2000, 0));
    final reminders = tester.getBottomLeft(find.text('Reminders')).dx;
    expect(reminders - tasksLeft(), closeTo(280, 1));
    await closeApp(tester);
  });

  testWidgets('divider positions are remembered', (tester) async {
    await setUpApp();
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    await openApp(tester);

    List<Offset> corners() => [
      for (final title in ['To Do List', 'Reminders'])
        tester.getBottomLeft(find.text(title)),
    ];
    await tester.drag(
      find.byKey(const Key('tasksDivider')),
      const Offset(0, 400),
    );
    await tester.pumpAndSettle();
    await tester.drag(
      find.byKey(const Key('notesDivider')),
      const Offset(-100, 0),
    );
    await tester.pumpAndSettle();
    final left = corners();

    // A new app over the same saved data.
    await closeApp(tester);
    await openApp(tester);
    expect(corners(), left);
    await closeApp(tester);
  });

  testWidgets('settings has a website link', (tester) async {
    await setUpApp();
    await openApp(tester);

    await tester.tap(find.text('O M N I'));
    await tester.pumpAndSettle();
    expect(find.text('Website'), findsOneWidget);
    await closeApp(tester);
  });

  testWidgets('deleting a search result removes that reminder', (tester) async {
    final notifier = await setUpApp(
      saved: {
        'remList': jsonEncode([
          ['Alpha', '01 Jan 2099, 10:30 AM', '1', '1'],
          ['Beta', '01 Jan 2099, 10:30 AM', '1', '2'],
        ]),
      },
    );
    await openApp(tester);

    await tester.enterText(field('SEARCH').at(2), 'bet');
    await tester.pumpAndSettle();
    expect(find.byType(ReminderItem), findsOneWidget);
    await tester.longPress(find.byIcon(Icons.timer_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    final rows = await stored('remList') as List;
    expect(rows.map((r) => (r as List).first), ['Alpha']);
    expect(notifier.log, contains('cancel 2'));
    await closeApp(tester);
  });

  testWidgets('clearing data empties every list', (tester) async {
    await setUpApp(
      saved: {
        'todoList': jsonEncode([
          ['Task', '0'],
        ]),
      },
    );
    await openApp(tester);

    await tester.tap(find.text('O M N I'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear Data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Nothing To Do'), findsOneWidget);
    expect(await stored('todoList'), isEmpty);
    await closeApp(tester);
  });
}
