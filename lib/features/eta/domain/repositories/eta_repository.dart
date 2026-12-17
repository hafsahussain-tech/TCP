import '../entities/eta_alert.dart';
import '../entities/eta_alert_settings.dart';

abstract class EtaRepository {
  Future<EtaAlertSettings?> getSettings(String passengerId, String serviceId);

  Future<void> saveSettings(EtaAlertSettings settings);

  Future<List<EtaAlert>> getAlerts(String passengerId);

  Future<void> createAlert(EtaAlert alert);
}
