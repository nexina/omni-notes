import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/config/resources.dart';
import 'package:omni_notes/core/utililty/file_picker_utils.dart';
import 'package:omni_notes/core/utililty/utility.dart';
import 'package:omni_notes/features/common/widget/background_builder.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_bloc.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_event.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_bloc.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_event.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_event.dart';
import 'package:omni_notes/features/settings/presentation/widget/about_header.dart';
import 'package:omni_notes/features/settings/presentation/widget/settings_tile.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_bloc.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_event.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _changeBackground(BuildContext context) async {
    final bloc = context.read<SettingsBloc>();
    final path = await pickImagePath();
    if (path != null) bloc.add(ChangeBackgroundEvent(path));
  }

  Future<void> _clearData(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all data?'),
        content: const Text(
          'This deletes every note, task and reminder on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    context.read<NoteBloc>().add(const ClearNotesEvent());
    context.read<TaskBloc>().add(const ClearTasksEvent());
    context.read<ReminderBloc>().add(const ClearRemindersEvent());
    context.read<SettingsBloc>().add(const ResetSettingsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundBuilder(
        child: SafeArea(
          child: Column(
            children: [
              const AboutHeader(),
              Expanded(
                child: ColoredBox(
                  color: Resources.primaryBackgroundColor,
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      SettingsTile(
                        label: 'Background Image',
                        onPressed: () => _changeBackground(context),
                      ),
                      const SettingsTile(
                        label: 'Website',
                        onPressed: openWebsite,
                      ),
                      SettingsTile(
                        label: 'Clear Data',
                        color: const Color.fromARGB(255, 255, 137, 129),
                        onPressed: () => _clearData(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
