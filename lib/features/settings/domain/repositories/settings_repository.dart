import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';

abstract class SettingsRepository {
  Settings getSettings();
  Future<void> saveBackground(String path);
  Future<void> saveDividers(Dividers dividers);
  Future<void> clear();
}
