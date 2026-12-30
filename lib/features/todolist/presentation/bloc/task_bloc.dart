import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';
import 'package:omni_notes/features/todolist/domain/usecase/tasks.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_event.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc({required this.getTasks, required this.saveTasks})
    : super(const TaskState()) {
    on<LoadTasksEvent>((event, emit) => emit(TaskState(tasks: getTasks())));
    on<AddTaskEvent>(
      (event, emit) =>
          _update(emit, [...state.tasks, Task(id: _nextId(state.tasks))]),
    );
    on<RenameTaskEvent>(
      (event, emit) => _update(emit, [
        for (final task in state.tasks)
          task.id == event.id ? task.copyWith(name: event.name) : task,
      ]),
    );
    on<ToggleTaskEvent>(_onToggle);
    on<DeleteTaskEvent>(
      (event, emit) =>
          _update(emit, state.tasks.where((t) => t.id != event.id).toList()),
    );
    on<AddSubtaskEvent>(
      (event, emit) => _updateTask(
        emit,
        event.taskId,
        (task) => task.copyWith(
          subtasks: [
            ...task.subtasks,
            Task(id: _nextId(task.subtasks)),
          ],
          collapsed: false,
        ),
      ),
    );
    on<ToggleSubtasksEvent>(
      (event, emit) => _updateTask(
        emit,
        event.taskId,
        (task) => task.copyWith(collapsed: !task.collapsed),
      ),
    );
    on<RenameSubtaskEvent>(
      (event, emit) => _updateSubtasks(
        emit,
        event.taskId,
        (subtasks) => [
          for (final t in subtasks)
            t.id == event.id ? t.copyWith(name: event.name) : t,
        ],
      ),
    );
    on<ToggleSubtaskEvent>(
      (event, emit) => _updateSubtasks(
        emit,
        event.taskId,
        (subtasks) => [
          for (final t in subtasks)
            t.id == event.id ? t.copyWith(done: !t.done) : t,
        ],
      ),
    );
    on<DeleteSubtaskEvent>(
      (event, emit) => _updateSubtasks(
        emit,
        event.taskId,
        (subtasks) => subtasks.where((t) => t.id != event.id).toList(),
      ),
    );
    on<SearchTasksEvent>(
      (event, emit) => emit(TaskState(tasks: state.tasks, query: event.query)),
    );
    on<ClearTasksEvent>((event, emit) => _update(emit, const []));
  }

  final GetTasks getTasks;
  final SaveTasks saveTasks;

  int _nextId(List<Task> tasks) =>
      tasks.fold(0, (max, t) => t.id >= max ? t.id + 1 : max);

  void _updateSubtasks(
    Emitter<TaskState> emit,
    int taskId,
    List<Task> Function(List<Task>) change,
  ) => _updateTask(
    emit,
    taskId,
    (task) => task.copyWith(subtasks: change(task.subtasks)),
  );

  void _updateTask(
    Emitter<TaskState> emit,
    int taskId,
    Task Function(Task) change,
  ) => _update(emit, [
    for (final task in state.tasks) task.id == taskId ? change(task) : task,
  ]);

  /// A finished task moves to the bottom of the list.
  void _onToggle(ToggleTaskEvent event, Emitter<TaskState> emit) {
    final tasks = [...state.tasks];
    final index = tasks.indexWhere((t) => t.id == event.id);
    if (index < 0) return;
    final task = tasks[index].copyWith(done: !tasks[index].done);
    tasks[index] = task;
    if (task.done) {
      tasks
        ..removeAt(index)
        ..add(task);
    }
    _update(emit, tasks);
  }

  void _update(Emitter<TaskState> emit, List<Task> tasks) {
    saveTasks(tasks);
    emit(TaskState(tasks: tasks, query: state.query));
  }
}
