import 'package:intl/intl.dart';
import 'package:omni_notes/core/class/list_storage.dart';
import 'package:omni_notes/core/config/constants.dart';
import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ReminderLocalDataSource {
  List<Reminder> getReminders();
  Future<void> saveReminders(List<Reminder> reminders);
}

/// Rows are [title, time, status, id]. Older data has no id.
class ReminderLocalDataSourceImpl implements ReminderLocalDataSource {
  ReminderLocalDataSourceImpl({required SharedPreferences prefs})
    : _storage = ListStorage(prefs, Constants.remindersKey);

  final ListStorage _storage;
  static final _format = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  List<Reminder> getReminders() {
    final rows = _storage.read();
    var nextId = 1;
    for (final row in rows) {
      if (row.length > 3 && int.parse(row[3]) >= nextId) {
        nextId = int.parse(row[3]) + 1;
      }
    }
    return [
      for (final row in rows)
        Reminder(
          id: row.length > 3 ? int.parse(row[3]) : nextId++,
          title: row[0],
          time: _format.parse(row[1]),
          active: row[2] == '1',
        ),
    ];
  }

  @override
  Future<void> saveReminders(List<Reminder> reminders) => _storage.write([
    for (final r in reminders)
      [r.title, _format.format(r.time), r.active ? '1' : '0', '${r.id}'],
  ]);
}
