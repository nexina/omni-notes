import 'package:omni_notes/core/config/constants.dart';
import 'package:omni_notes/features/settings/domain/entities/settings_entity.dart';

class SettingsState {
  const SettingsState({
    this.backgroundImage = Constants.backgroundImagePath,
    this.dividers = const Dividers(),
  });

  final String backgroundImage;
  final Dividers dividers;
}
