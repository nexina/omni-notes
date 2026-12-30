class Task {
  const Task({
    required this.id,
    this.name = '',
    this.done = false,
    this.subtasks = const [],
    this.collapsed = false,
  });

  /// Identifies the task while the app runs. Not saved.
  final int id;
  final String name;
  final bool done;

  /// Steps of this task. A subtask has no subtasks of its own.
  final List<Task> subtasks;

  /// Whether the subtasks are hidden. Not saved.
  final bool collapsed;

  Task copyWith({
    String? name,
    bool? done,
    List<Task>? subtasks,
    bool? collapsed,
  }) => Task(
    id: id,
    name: name ?? this.name,
    done: done ?? this.done,
    subtasks: subtasks ?? this.subtasks,
    collapsed: collapsed ?? this.collapsed,
  );
}
