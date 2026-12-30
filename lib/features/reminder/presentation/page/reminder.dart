import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/common/widget/searchable_list.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_bloc.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_event.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_state.dart';
import 'package:omni_notes/features/reminder/presentation/widget/reminder_item.dart';

class ReminderPage extends StatelessWidget {
  const ReminderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ReminderBloc>();
    return BlocBuilder<ReminderBloc, ReminderState>(
      builder: (context, state) => SearchableList(
        query: state.query,
        onSearch: (query) => bloc.add(SearchRemindersEvent(query)),
        total: state.reminders.length,
        emptyText: 'No Reminders',
        itemCount: state.visible.length,
        itemBuilder: (context, index) {
          final reminder = state.visible[index];
          return ReminderItem(
            key: ValueKey(reminder.id),
            reminder: reminder,
            onRename: (title) =>
                bloc.add(RenameReminderEvent(reminder.id, title)),
            onEnable: (time) =>
                bloc.add(EnableReminderEvent(reminder.id, time)),
            onDisable: () => bloc.add(DisableReminderEvent(reminder.id)),
            onDelete: () => bloc.add(DeleteReminderEvent(reminder.id)),
          );
        },
      ),
    );
  }
}
