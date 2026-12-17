import '../entities/eta_alert_settings.dart';
import '../repositories/eta_repository.dart';

class SaveEtaSettingsUseCase {
  final EtaRepository repository;

  const SaveEtaSettingsUseCase(this.repository);

  Future<void> call(EtaAlertSettings settings) {
    if (settings.alertBeforeMinutes < 1) {
      throw ArgumentError('Alert threshold must be at least 1 minute.');
    }

    return repository.saveSettings(settings);
  }
}
