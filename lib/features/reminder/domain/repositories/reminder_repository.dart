import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';

abstract class ReminderRepository {
  List<Reminder> getReminders();
  Future<void> saveReminders(List<Reminder> reminders);
}
