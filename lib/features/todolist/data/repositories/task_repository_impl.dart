import 'package:omni_notes/features/todolist/data/datasource/local/task_local_datasource.dart';
import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';
import 'package:omni_notes/features/todolist/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl({required this.localDataSource});

  final TaskLocalDataSource localDataSource;

  @override
  List<Task> getTasks() => localDataSource.getTasks();

  @override
  Future<void> saveTasks(List<Task> tasks) => localDataSource.saveTasks(tasks);
}
