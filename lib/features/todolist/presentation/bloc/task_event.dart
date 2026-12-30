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

class AddSubtaskEvent extends TaskEvent {
  const AddSubtaskEvent(this.taskId);

  final int taskId;
}

class RenameSubtaskEvent extends TaskEvent {
  const RenameSubtaskEvent(this.taskId, this.id, this.name);

  final int taskId;
  final int id;
  final String name;
}

class ToggleSubtaskEvent extends TaskEvent {
  const ToggleSubtaskEvent(this.taskId, this.id);

  final int taskId;
  final int id;
}

class DeleteSubtaskEvent extends TaskEvent {
  const DeleteSubtaskEvent(this.taskId, this.id);

  final int taskId;
  final int id;
}

class ToggleSubtasksEvent extends TaskEvent {
  const ToggleSubtasksEvent(this.taskId);

  final int taskId;
}

class SearchTasksEvent extends TaskEvent {
  const SearchTasksEvent(this.query);

  final String query;
}

class ClearTasksEvent extends TaskEvent {
  const ClearTasksEvent();
}
