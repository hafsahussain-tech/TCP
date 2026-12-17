import '../entities/eta_alert_settings.dart';
import '../repositories/eta_repository.dart';

class GetEtaSettingsUseCase {
  final EtaRepository repository;

  const GetEtaSettingsUseCase(this.repository);

  Future<EtaAlertSettings?> call(String passengerId, String serviceId) {
    return repository.getSettings(passengerId, serviceId);
  }
}
