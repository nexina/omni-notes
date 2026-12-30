import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/core/di/injection_container.dart' as di;
import 'package:omni_notes/core/router/app_router.dart';
import 'package:omni_notes/core/services/notification_service.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_bloc.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_event.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_bloc.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_event.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_event.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_bloc.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(notifier: await createNotifier());
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              di.getIt<SettingsBloc>()..add(const LoadSettingsEvent()),
        ),
        BlocProvider(
          create: (_) => di.getIt<NoteBloc>()..add(const LoadNotesEvent()),
        ),
        BlocProvider(
          create: (_) => di.getIt<TaskBloc>()..add(const LoadTasksEvent()),
        ),
        // Not lazy: reminders must run even while their tab is closed.
        BlocProvider(
          lazy: false,
          create: (_) =>
              di.getIt<ReminderBloc>()..add(const LoadRemindersEvent()),
        ),
      ],
      child: MaterialApp.router(
        title: 'Omni Notes',
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
