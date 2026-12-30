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
      Task(
        id: index,
        name: row[0],
        done: row[1] == '1',
        subtasks: [
          for (var i = 2; i + 1 < row.length; i += 2)
            Task(id: i ~/ 2 - 1, name: row[i], done: row[i + 1] == '1'),
        ],
      ),
  ];

  @override
  Future<void> saveTasks(List<Task> tasks) => _storage.write([
    // A row is the task's name and state, then the same for each subtask.
    for (final task in tasks)
      [
        for (final t in [task, ...task.subtasks]) ...[
          t.name,
          t.done ? '1' : '0',
        ],
      ],
  ]);
}
