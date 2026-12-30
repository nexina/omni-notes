import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/todolist/domain/entities/task_entity.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({
    super.key,
    required this.task,
    required this.onRename,
    required this.onToggle,
    required this.onDelete,
    required this.onAddSubtask,
    required this.onRenameSubtask,
    required this.onToggleSubtask,
    required this.onDeleteSubtask,
    required this.onToggleSubtasks,
    this.searching = false,
  });

  final Task task;
  final ValueChanged<String> onRename;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onAddSubtask;
  final void Function(int id, String name) onRenameSubtask;
  final ValueChanged<int> onToggleSubtask;
  final ValueChanged<int> onDeleteSubtask;
  final VoidCallback onToggleSubtasks;

  /// Subtasks are all shown while searching, so that matches are visible.
  final bool searching;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  /// The subtask just added, which takes the keyboard focus.
  int? _addedId;

  @override
  void didUpdateWidget(TaskItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.task.subtasks.length == oldWidget.task.subtasks.length + 1) {
      _addedId = widget.task.subtasks.last.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    // A task with subtasks can be collapsed.
    final collapsible = widget.task.subtasks.isNotEmpty && !widget.searching;
    final collapsed = collapsible && widget.task.collapsed;
    // So that showing the subtasks again does not take the focus.
    if (collapsed) _addedId = null;
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Resources.primaryLineColor),
      ),
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Resources.primaryLineColor),
                    ),
                  ),
                  child: Center(
                    child: IconButton(
                      onPressed: widget.onDelete,
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Resources.primaryLineColor,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: _NameField(
                      name: widget.task.name,
                      done: widget.task.done,
                      hint: 'New Task',
                      onChanged: widget.onRename,
                    ),
                  ),
                ),
                if (collapsible)
                  Center(
                    child: IconButton(
                      onPressed: widget.onToggleSubtasks,
                      tooltip: collapsed ? 'Show subtasks' : 'Hide subtasks',
                      icon: Icon(
                        collapsed ? Icons.expand_more : Icons.expand_less,
                        color: Resources.primaryLineColor,
                      ),
                    ),
                  ),
                Center(
                  child: IconButton(
                    onPressed: widget.onAddSubtask,
                    tooltip: 'Add subtask',
                    icon: const Icon(
                      Icons.add,
                      color: Resources.primaryLineColor,
                    ),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Center(
                    child: _DoneBox(
                      done: widget.task.done,
                      onToggle: widget.onToggle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final subtask in collapsed ? <Task>[] : widget.task.subtasks)
            Container(
              key: ValueKey(subtask.id),
              padding: const EdgeInsets.only(left: 50),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Resources.primaryLineColor),
                ),
              ),
              child: Row(
                children: [
                  _DoneBox(
                    done: subtask.done,
                    onToggle: () => widget.onToggleSubtask(subtask.id),
                  ),
                  Expanded(
                    child: _NameField(
                      name: subtask.name,
                      done: subtask.done,
                      hint: 'New Subtask',
                      autofocus: subtask.id == _addedId,
                      textAlign: TextAlign.start,
                      onChanged: (name) =>
                          widget.onRenameSubtask(subtask.id, name),
                    ),
                  ),
                  SizedBox(
                    width: 50,
                    child: IconButton(
                      onPressed: () => widget.onDeleteSubtask(subtask.id),
                      tooltip: 'Delete subtask',
                      icon: const Icon(
                        Icons.close,
                        size: 18,
                        color: Resources.primaryLineColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DoneBox extends StatelessWidget {
  const _DoneBox({required this.done, required this.onToggle});

  final bool done;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => Checkbox(
    value: done,
    onChanged: (_) => onToggle(),
    side: const BorderSide(color: Resources.primaryLineColor, width: 2),
  );
}

/// The editable name of a task or subtask, struck through when done.
class _NameField extends StatefulWidget {
  const _NameField({
    required this.name,
    required this.done,
    required this.hint,
    required this.onChanged,
    this.autofocus = false,
    this.textAlign = TextAlign.center,
  });

  final String name;
  final bool done;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool autofocus;
  final TextAlign textAlign;

  @override
  State<_NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<_NameField> {
  late final _name = TextEditingController(text: widget.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _name,
    onChanged: widget.onChanged,
    autofocus: widget.autofocus,
    maxLines: null,
    textAlign: widget.textAlign,
    decoration: InputDecoration(
      contentPadding: const EdgeInsets.all(10),
      hintText: widget.hint,
      hintStyle: const TextStyle(color: Color.fromARGB(150, 173, 173, 173)),
      border: InputBorder.none,
    ),
    style: TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontFamily: 'Inria Sans',
      decoration: widget.done
          ? TextDecoration.lineThrough
          : TextDecoration.none,
      decorationColor: const Color.fromARGB(255, 255, 0, 0),
      decorationStyle: TextDecorationStyle.wavy,
    ),
  );
}
