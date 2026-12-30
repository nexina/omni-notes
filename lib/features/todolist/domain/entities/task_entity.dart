class Task {
  const Task({required this.id, this.name = '', this.done = false});

  /// Identifies the task while the app runs. Not saved.
  final int id;
  final String name;
  final bool done;

  Task copyWith({String? name, bool? done}) =>
      Task(id: id, name: name ?? this.name, done: done ?? this.done);
}
