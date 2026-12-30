import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';

class TaskState {
  const TaskState({this.tasks = const [], this.query = ''});

  final List<Task> tasks;
  final String query;

  /// Tasks whose name, or a subtask's name, contains the query.
  List<Task> get visible =>
      tasks.where((task) => [task, ...task.subtasks].any(_matches)).toList();

  bool _matches(Task t) => t.name.toLowerCase().contains(query.toLowerCase());
}
