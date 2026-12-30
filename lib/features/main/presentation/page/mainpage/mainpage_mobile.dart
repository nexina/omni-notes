import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/features/main/presentation/page/mainpage.dart';
import 'package:omni_notes/features/main/presentation/widget/omni_button.dart';
import 'package:omni_notes/features/main/presentation/widget/panel.dart';
import 'package:omni_notes/features/notes/presentation/page/notes.dart';
import 'package:omni_notes/features/reminder/presentation/page/reminder.dart';
import 'package:omni_notes/features/todolist/presentation/page/todolist.dart';

/// One list at a time, chosen by tab, with an add button below.
class MainPageMobile extends StatelessWidget {
  const MainPageMobile({super.key});

  Tab _tab(String icon) =>
      Tab(height: 60, icon: Image.asset(icon, height: 25, width: 25));

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: Section.values.length,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(17, 20, 17, 0),
                child: Panel(
                  child: Column(
                    children: [
                      TabBar(
                        tabAlignment: TabAlignment.center,
                        indicatorColor: Resources.secondaryLineColor,
                        tabs: [
                          _tab('assets/icons/Notes.png'),
                          _tab('assets/icons/ToDoList.png'),
                          _tab('assets/icons/Reminder.png'),
                        ],
                      ),
                      const Expanded(
                        child: TabBarView(
                          physics: BouncingScrollPhysics(),
                          children: [
                            NotesPage(),
                            ToDoListPage(),
                            ReminderPage(),
                          ],
                        ),
                      ),
                      Container(
                        height: 80,
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Resources.primaryLineColor),
                          ),
                        ),
                        child: Center(
                          widthFactor: 1,
                          child: Builder(
                            builder: (context) => IconButton(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 8,
                              ),
                              onPressed: () => createItem(
                                context,
                                Section.values[DefaultTabController.of(
                                  context,
                                ).index],
                              ),
                              icon: Image.asset('assets/icons/Add.png'),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: OmniButton(),
            ),
          ],
        ),
      ),
    );
  }
}
