import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/main/presentation/page/mainpage.dart';
import 'package:omni_notes/features/main/presentation/widget/omni_button.dart';
import 'package:omni_notes/features/main/presentation/widget/panel.dart';
import 'package:omni_notes/features/notes/presentation/page/notes.dart';
import 'package:omni_notes/features/reminder/presentation/page/reminder.dart';
import 'package:omni_notes/features/todolist/presentation/page/todolist.dart';

/// Notes on the left, tasks above reminders on the right.
class MainPageDesktop extends StatelessWidget {
  const MainPageDesktop({super.key});

  Widget _section(
    BuildContext context,
    Section section,
    String title,
    String icon,
    Widget list,
  ) {
    return Panel(
      child: Column(
        children: [
          Expanded(child: list),
          SizedBox(
            height: 60,
            child: Row(
              children: [
                const SizedBox(width: 20),
                Image.asset(icon, width: 15, height: 15),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Resources.tertiaryTextColor,
                      fontFamily: 'Inria Sans',
                    ),
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: IconButton(
                    onPressed: () => createItem(context, section),
                    icon: const Icon(
                      Icons.add,
                      size: 30,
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: _section(
                    context,
                    Section.notes,
                    'Notes',
                    'assets/icons/Notes.png',
                    const NotesPage(),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: _section(
                          context,
                          Section.tasks,
                          'To Do List',
                          'assets/icons/ToDoList.png',
                          const ToDoListPage(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: _section(
                          context,
                          Section.reminders,
                          'Reminders',
                          'assets/icons/Reminder.png',
                          const ReminderPage(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const Padding(padding: EdgeInsets.only(bottom: 8), child: OmniButton()),
      ],
    );
  }
}
