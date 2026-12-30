import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';
import 'package:omni_notes/features/todolist/domain/repositories/task_repository.dart';

class GetTasks {
  GetTasks(this.repository);

  final TaskRepository repository;

  List<Task> call() => repository.getTasks();
}

class SaveTasks {
  SaveTasks(this.repository);

  final TaskRepository repository;

  Future<void> call(List<Task> tasks) => repository.saveTasks(tasks);
}
