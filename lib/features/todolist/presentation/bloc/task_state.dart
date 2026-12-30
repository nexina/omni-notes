import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';

class TaskState {
  const TaskState({this.tasks = const [], this.query = ''});

  final List<Task> tasks;
  final String query;

  List<Task> get visible => tasks
      .where((t) => t.name.toLowerCase().contains(query.toLowerCase()))
      .toList();
}
