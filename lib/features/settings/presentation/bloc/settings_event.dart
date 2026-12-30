import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';

sealed class SettingsEvent {
  const SettingsEvent();
}

class LoadSettingsEvent extends SettingsEvent {
  const LoadSettingsEvent();
}

class ChangeBackgroundEvent extends SettingsEvent {
  const ChangeBackgroundEvent(this.path);

  final String path;
}

class MoveDividersEvent extends SettingsEvent {
  const MoveDividersEvent(this.dividers);

  final Dividers dividers;
}

class ResetSettingsEvent extends SettingsEvent {
  const ResetSettingsEvent();
}
