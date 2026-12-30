import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';

abstract class TaskRepository {
  List<Task> getTasks();
  Future<void> saveTasks(List<Task> tasks);
}
