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
  });

  final Task task;
  final ValueChanged<String> onRename;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  late final _name = TextEditingController(text: widget.task.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Resources.primaryLineColor),
      ),
      child: IntrinsicHeight(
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
                child: TextField(
                  controller: _name,
                  onChanged: widget.onRename,
                  maxLines: null,
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.all(10),
                    hintText: 'New Task',
                    hintStyle: TextStyle(
                      color: Color.fromARGB(150, 173, 173, 173),
                    ),
                    border: InputBorder.none,
                  ),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Inria Sans',
                    decoration: widget.task.done
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: const Color.fromARGB(255, 255, 0, 0),
                    decorationStyle: TextDecorationStyle.wavy,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 50,
              child: Center(
                child: Checkbox(
                  value: widget.task.done,
                  onChanged: (_) => widget.onToggle(),
                  side: const BorderSide(
                    color: Resources.primaryLineColor,
                    width: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
