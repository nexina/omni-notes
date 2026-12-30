import 'package:omni_notes/core/class/list_storage.dart';
import 'package:omni_notes/core/config/constants.dart';
import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class TaskLocalDataSource {
  List<Task> getTasks();
  Future<void> saveTasks(List<Task> tasks);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  TaskLocalDataSourceImpl({required SharedPreferences prefs})
    : _storage = ListStorage(prefs, Constants.tasksKey);

  final ListStorage _storage;

  @override
  List<Task> getTasks() => [
    for (final (index, row) in _storage.read().indexed)
      Task(id: index, name: row[0], done: row[1] == '1'),
  ];

  @override
  Future<void> saveTasks(List<Task> tasks) => _storage.write([
    for (final task in tasks) [task.name, task.done ? '1' : '0'],
  ]);
}
