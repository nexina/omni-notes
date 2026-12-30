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

class ResetSettingsEvent extends SettingsEvent {
  const ResetSettingsEvent();
}
