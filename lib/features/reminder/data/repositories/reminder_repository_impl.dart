import 'package:omni_notes/features/reminder/data/datasource/local/reminder_local_datasource.dart';
import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';
import 'package:omni_notes/features/reminder/domain/repositories/reminder_repository.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  ReminderRepositoryImpl({required this.localDataSource});

  final ReminderLocalDataSource localDataSource;

  @override
  List<Reminder> getReminders() => localDataSource.getReminders();

  @override
  Future<void> saveReminders(List<Reminder> reminders) =>
      localDataSource.saveReminders(reminders);
}
