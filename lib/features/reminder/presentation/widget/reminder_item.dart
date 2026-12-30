import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/common/widget/delete_sheet.dart';
import 'package:omni_notes/features/reminder/domain/entities/reminder_entity.dart';
import 'package:omni_notes/features/reminder/presentation/widget/pick_reminder_time.dart';

class ReminderItem extends StatefulWidget {
  const ReminderItem({
    super.key,
    required this.reminder,
    required this.onRename,
    required this.onEnable,
    required this.onDisable,
    required this.onDelete,
  });

  final Reminder reminder;
  final ValueChanged<String> onRename;
  final ValueChanged<DateTime> onEnable;
  final VoidCallback onDisable;
  final VoidCallback onDelete;

  @override
  State<ReminderItem> createState() => _ReminderItemState();
}

class _ReminderItemState extends State<ReminderItem> {
  late final _title = TextEditingController(text: widget.reminder.title);

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (widget.reminder.active) {
      widget.onDisable();
      return;
    }
    final time = await pickReminderTime(context, widget.reminder.time);
    if (time != null && mounted) widget.onEnable(time);
  }

  void _showMenu() => showDeleteSheet(
    context,
    onDelete: widget.onDelete,
    extra: [
      ListTile(
        leading: const Icon(Icons.select_all),
        title: const Text('Select Reminder Title'),
        onTap: () {
          Navigator.pop(context);
          _title.selection = TextSelection(
            baseOffset: 0,
            extentOffset: _title.text.length,
          );
        },
      ),
    ],
  );

  List<Widget> _detail(IconData icon, String text) => [
    Padding(
      padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
      child: Icon(
        icon,
        color: const Color.fromARGB(255, 182, 182, 182),
        size: 10,
      ),
    ),
    Text(
      text,
      style: const TextStyle(
        color: Resources.secondaryTextColor,
        fontSize: 10,
        fontFamily: 'Inria Sans',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final reminder = widget.reminder;
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Resources.primaryLineColor),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onLongPress: _showMenu,
                child: Padding(
                  padding: const EdgeInsets.all(13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _title,
                        onChanged: widget.onRename,
                        decoration: const InputDecoration(
                          hintText: 'New Reminder',
                          hintStyle: TextStyle(
                            color: Color.fromARGB(128, 255, 255, 255),
                          ),
                          border: InputBorder.none,
                          isCollapsed: true,
                          contentPadding: EdgeInsets.all(4),
                        ),
                        style: const TextStyle(
                          color: Resources.primaryTextColor,
                          fontSize: 18,
                          fontFamily: 'Inria Sans',
                        ),
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          ..._detail(
                            Icons.timer_outlined,
                            DateFormat('hh:mm a').format(reminder.time),
                          ),
                          const SizedBox(width: 5),
                          ..._detail(
                            Icons.calendar_today_outlined,
                            DateFormat('dd MMM yyyy').format(reminder.time),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: 60,
              height: 80,
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: Resources.primaryLineColor),
                ),
              ),
              child: IconButton(
                onPressed: _toggle,
                icon: Icon(
                  reminder.active
                      ? Icons.notifications_active_outlined
                      : Icons.notification_add_outlined,
                  color: Resources.primaryLineColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
