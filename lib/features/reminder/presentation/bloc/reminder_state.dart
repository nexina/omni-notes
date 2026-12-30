import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';

class ReminderState {
  const ReminderState({this.reminders = const [], this.query = ''});

  final List<Reminder> reminders;
  final String query;

  List<Reminder> get visible => reminders
      .where((r) => r.title.toLowerCase().contains(query.toLowerCase()))
      .toList();
}
