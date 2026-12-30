import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';
import 'package:omni_notes/features/todolist/domain/usecase/tasks.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_event.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc({required this.getTasks, required this.saveTasks})
    : super(const TaskState()) {
    on<LoadTasksEvent>((event, emit) => emit(TaskState(tasks: getTasks())));
    on<AddTaskEvent>((event, emit) {
      final id = state.tasks.fold(0, (max, t) => t.id >= max ? t.id + 1 : max);
      _update(emit, [...state.tasks, Task(id: id)]);
    });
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
    on<SearchTasksEvent>(
      (event, emit) => emit(TaskState(tasks: state.tasks, query: event.query)),
    );
    on<ClearTasksEvent>((event, emit) => _update(emit, const []));
  }

  final GetTasks getTasks;
  final SaveTasks saveTasks;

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
