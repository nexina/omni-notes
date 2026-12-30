import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/router/app_router.dart';
import 'package:omni_notes/core/utililty/utility.dart';
import 'package:omni_notes/features/common/widget/background_builder.dart';
import 'package:omni_notes/features/main/presentation/page/mainpage/mainpage_desktop.dart';
import 'package:omni_notes/features/main/presentation/page/mainpage/mainpage_mobile.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_bloc.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_event.dart';
import 'package:omni_notes/features/reminder/presentation/widget/pick_reminder_time.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_bloc.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_event.dart';

/// The three lists, in tab order.
enum Section { notes, tasks, reminders }

/// Creates a new item in [section].
Future<void> createItem(BuildContext context, Section section) async {
  switch (section) {
    case Section.notes:
      AppRouter.openEditor(context);
    case Section.tasks:
      context.read<TaskBloc>().add(const AddTaskEvent());
    case Section.reminders:
      final bloc = context.read<ReminderBloc>();
      final time = await pickReminderTime(context, DateTime.now());
      if (time != null) bloc.add(AddReminderEvent(time));
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = isMobileLayout(MediaQuery.sizeOf(context).width);
    return Scaffold(
      body: BackgroundBuilder(
        child: mobile ? const MainPageMobile() : const MainPageDesktop(),
      ),
    );
  }
}
