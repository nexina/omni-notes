import 'package:get_it/get_it.dart';
import 'package:omni_notes/core/services/notification_service.dart';
import 'package:omni_notes/features/notes/data/datasource/local/note_local_datasource.dart';
import 'package:omni_notes/features/notes/data/repositories/note_repository_impl.dart';
import 'package:omni_notes/features/notes/domain/repositories/note_repository.dart';
import 'package:omni_notes/features/notes/domain/usecase/notes.dart';
import 'package:omni_notes/features/notes/presentation/bloc/note_bloc.dart';
import 'package:omni_notes/features/reminder/data/datasource/local/reminder_local_datasource.dart';
import 'package:omni_notes/features/reminder/data/repositories/reminder_repository_impl.dart';
import 'package:omni_notes/features/reminder/domain/repositories/reminder_repository.dart';
import 'package:omni_notes/features/reminder/domain/usecase/reminders.dart';
import 'package:omni_notes/features/reminder/presentation/bloc/reminder_bloc.dart';
import 'package:omni_notes/features/settings/data/datasource/local/settings_local_datasource.dart';
import 'package:omni_notes/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:omni_notes/features/settings/domain/repositories/settings_repository.dart';
import 'package:omni_notes/features/settings/domain/usecase/settings.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:omni_notes/features/todolist/data/datasource/local/task_local_datasource.dart';
import 'package:omni_notes/features/todolist/data/repositories/task_repository_impl.dart';
import 'package:omni_notes/features/todolist/domain/repositories/task_repository.dart';
import 'package:omni_notes/features/todolist/domain/usecase/tasks.dart';
import 'package:omni_notes/features/todolist/presentation/bloc/task_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> init({required ReminderNotifier notifier}) async {
  /// External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  getIt.registerLazySingleton<ReminderNotifier>(() => notifier);

  /// Data sources
  getIt.registerLazySingleton<NoteLocalDataSource>(
    () => NoteLocalDataSourceImpl(prefs: getIt()),
  );
  getIt.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(prefs: getIt()),
  );
  getIt.registerLazySingleton<ReminderLocalDataSource>(
    () => ReminderLocalDataSourceImpl(prefs: getIt()),
  );
  getIt.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSourceImpl(prefs: getIt()),
  );

  /// Repositories
  getIt.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(localDataSource: getIt()),
  );
  getIt.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(localDataSource: getIt()),
  );
  getIt.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(localDataSource: getIt()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(localDataSource: getIt()),
  );

  /// Use cases
  getIt.registerLazySingleton(() => GetNotes(getIt()));
  getIt.registerLazySingleton(() => SaveNotes(getIt()));
  getIt.registerLazySingleton(() => GetTasks(getIt()));
  getIt.registerLazySingleton(() => SaveTasks(getIt()));
  getIt.registerLazySingleton(() => GetReminders(getIt()));
  getIt.registerLazySingleton(() => SaveReminders(getIt()));
  getIt.registerLazySingleton(() => GetSettings(getIt()));
  getIt.registerLazySingleton(() => SaveBackground(getIt()));
  getIt.registerLazySingleton(() => SaveDividers(getIt()));
  getIt.registerLazySingleton(() => ClearSettings(getIt()));

  /// BLoCs
  getIt.registerFactory(() => NoteBloc(getNotes: getIt(), saveNotes: getIt()));
  getIt.registerFactory(() => TaskBloc(getTasks: getIt(), saveTasks: getIt()));
  getIt.registerFactory(
    () => ReminderBloc(
      getReminders: getIt(),
      saveReminders: getIt(),
      notifier: getIt(),
    ),
  );
  getIt.registerFactory(
    () => SettingsBloc(
      getSettings: getIt(),
      saveBackground: getIt(),
      saveDividers: getIt(),
      clearSettings: getIt(),
    ),
  );
}
