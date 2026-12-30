import 'dart:io';

import 'package:omni_notes/core/config/constants.dart';
import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SettingsLocalDataSource {
  Settings getSettings();
  Future<void> saveBackground(String path);
  Future<void> clear();
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  SettingsLocalDataSourceImpl({required this.prefs});

  final SharedPreferences prefs;

  @override
  Settings getSettings() {
    final saved = prefs.getString(Constants.backgroundKey);
    // A picked image may have been moved or deleted since.
    final usable = saved != null && File(saved).existsSync();
    return Settings(
      backgroundImage: usable ? saved : Constants.backgroundImagePath,
    );
  }

  @override
  Future<void> saveBackground(String path) =>
      prefs.setString(Constants.backgroundKey, path);

  @override
  Future<void> clear() => prefs.remove(Constants.backgroundKey);
}
