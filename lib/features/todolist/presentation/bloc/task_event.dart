sealed class TaskEvent {
  const TaskEvent();
}

class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

class AddTaskEvent extends TaskEvent {
  const AddTaskEvent();
}

class RenameTaskEvent extends TaskEvent {
  const RenameTaskEvent(this.id, this.name);

  final int id;
  final String name;
}

class ToggleTaskEvent extends TaskEvent {
  const ToggleTaskEvent(this.id);

  final int id;
}

class DeleteTaskEvent extends TaskEvent {
  const DeleteTaskEvent(this.id);

  final int id;
}

class SearchTasksEvent extends TaskEvent {
  const SearchTasksEvent(this.query);

  final String query;
}

class ClearTasksEvent extends TaskEvent {
  const ClearTasksEvent();
}
