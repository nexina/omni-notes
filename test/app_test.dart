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
