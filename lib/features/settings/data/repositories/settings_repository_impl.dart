import 'package:omni_notes/features/settings/data/datasource/local/settings_local_datasource.dart';
import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';
import 'package:omni_notes/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl({required this.localDataSource});

  final SettingsLocalDataSource localDataSource;

  @override
  Settings getSettings() => localDataSource.getSettings();

  @override
  Future<void> saveBackground(String path) =>
      localDataSource.saveBackground(path);

  @override
  Future<void> saveDividers(Dividers dividers) =>
      localDataSource.saveDividers(dividers);

  @override
  Future<void> clear() => localDataSource.clear();
}
