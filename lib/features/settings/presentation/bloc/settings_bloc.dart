import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/settings/domain/usecase/settings.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_event.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required GetSettings getSettings,
    required SaveBackground saveBackground,
    required ClearSettings clearSettings,
  }) : super(const SettingsState()) {
    on<LoadSettingsEvent>(
      (event, emit) =>
          emit(SettingsState(backgroundImage: getSettings().backgroundImage)),
    );
    on<ChangeBackgroundEvent>((event, emit) {
      saveBackground(event.path);
      emit(SettingsState(backgroundImage: event.path));
    });
    on<ResetSettingsEvent>((event, emit) {
      clearSettings();
      emit(const SettingsState());
    });
  }
}
