import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omni_notes/features/settings/domain/usecase/settings.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_event.dart';
import 'package:omni_notes/features/settings/presentation/bloc/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required GetSettings getSettings,
    required SaveBackground saveBackground,
    required SaveDividers saveDividers,
    required ClearSettings clearSettings,
  }) : super(const SettingsState()) {
    on<LoadSettingsEvent>((event, emit) {
      final settings = getSettings();
      emit(
        SettingsState(
          backgroundImage: settings.backgroundImage,
          dividers: settings.dividers,
        ),
      );
    });
    on<ChangeBackgroundEvent>((event, emit) {
      saveBackground(event.path);
      emit(
        SettingsState(backgroundImage: event.path, dividers: state.dividers),
      );
    });
    on<MoveDividersEvent>((event, emit) {
      saveDividers(event.dividers);
      emit(
        SettingsState(
          backgroundImage: state.backgroundImage,
          dividers: event.dividers,
        ),
      );
    });
    on<ResetSettingsEvent>((event, emit) {
      clearSettings();
      emit(const SettingsState());
    });
  }
}
