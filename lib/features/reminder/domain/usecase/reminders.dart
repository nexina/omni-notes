import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';
import 'package:omni_notes/features/reminder/domain/repositories/reminder_repository.dart';

class GetReminders {
  GetReminders(this.repository);

  final ReminderRepository repository;

  List<Reminder> call() => repository.getReminders();
}

class SaveReminders {
  SaveReminders(this.repository);

  final ReminderRepository repository;

  Future<void> call(List<Reminder> reminders) =>
      repository.saveReminders(reminders);
}
