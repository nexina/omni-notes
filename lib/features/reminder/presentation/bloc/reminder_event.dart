sealed class ReminderEvent {
  const ReminderEvent();
}

class LoadRemindersEvent extends ReminderEvent {
  const LoadRemindersEvent();
}

class AddReminderEvent extends ReminderEvent {
  const AddReminderEvent(this.time);

  final DateTime time;
}

class RenameReminderEvent extends ReminderEvent {
  const RenameReminderEvent(this.id, this.title);

  final int id;
  final String title;
}

class EnableReminderEvent extends ReminderEvent {
  const EnableReminderEvent(this.id, this.time);

  final int id;
  final DateTime time;
}

class DisableReminderEvent extends ReminderEvent {
  const DisableReminderEvent(this.id);

  final int id;
}

class DeleteReminderEvent extends ReminderEvent {
  const DeleteReminderEvent(this.id);

  final int id;
}

class SearchRemindersEvent extends ReminderEvent {
  const SearchRemindersEvent(this.query);

  final String query;
}

class ClearRemindersEvent extends ReminderEvent {
  const ClearRemindersEvent();
}

/// Sent regularly to mark reminders whose time has come.
class CheckDueRemindersEvent extends ReminderEvent {
  const CheckDueRemindersEvent([this.now]);

  final DateTime? now;
}
