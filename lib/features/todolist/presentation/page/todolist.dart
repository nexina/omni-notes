import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/common/widget/searchable_list.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_bloc.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_event.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_state.dart';
import 'package:omni_notes/features/todolist/presentation/widget/task_item.dart';

class ToDoListPage extends StatelessWidget {
  const ToDoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<TaskBloc>();
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) => SearchableList(
        query: state.query,
        onSearch: (query) => bloc.add(SearchTasksEvent(query)),
        total: state.tasks.length,
        emptyText: 'Nothing To Do',
        itemCount: state.visible.length,
        itemBuilder: (context, index) {
          final task = state.visible[index];
          return TaskItem(
            key: ValueKey(task.id),
            task: task,
            searching: state.query.isNotEmpty,
            onToggleSubtasks: () => bloc.add(ToggleSubtasksEvent(task.id)),
            onRename: (name) => bloc.add(RenameTaskEvent(task.id, name)),
            onToggle: () => bloc.add(ToggleTaskEvent(task.id)),
            onDelete: () => bloc.add(DeleteTaskEvent(task.id)),
            onAddSubtask: () => bloc.add(AddSubtaskEvent(task.id)),
            onRenameSubtask: (id, name) =>
                bloc.add(RenameSubtaskEvent(task.id, id, name)),
            onToggleSubtask: (id) => bloc.add(ToggleSubtaskEvent(task.id, id)),
            onDeleteSubtask: (id) => bloc.add(DeleteSubtaskEvent(task.id, id)),
          );
        },
      ),
    );
  }
}
