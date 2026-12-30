import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';
import 'package:omni_notes/features/settings/domain/repositories/settings_repository.dart';

class GetSettings {
  GetSettings(this.repository);

  final SettingsRepository repository;

  Settings call() => repository.getSettings();
}

class SaveBackground {
  SaveBackground(this.repository);

  final SettingsRepository repository;

  Future<void> call(String path) => repository.saveBackground(path);
}

class SaveDividers {
  SaveDividers(this.repository);

  final SettingsRepository repository;

  Future<void> call(Dividers dividers) => repository.saveDividers(dividers);
}

class ClearSettings {
  ClearSettings(this.repository);

  final SettingsRepository repository;

  Future<void> call() => repository.clear();
}
