import '../../../../core/errors/app_exception.dart';
import '../models/eta_alert_model.dart';
import '../models/eta_alert_settings_model.dart';

abstract class EtaRemoteDataSource {
  Future<EtaAlertSettingsModel?> getSettings(
    String passengerId,
    String serviceId,
  );

  Future<void> saveSettings(EtaAlertSettingsModel settings);

  Future<List<EtaAlertModel>> getAlerts(String passengerId);

  Future<void> createAlert(EtaAlertModel alert);
}

class EtaRemoteDataSourceImpl implements EtaRemoteDataSource {
  @override
  Future<EtaAlertSettingsModel?> getSettings(
    String passengerId,
    String serviceId,
  ) {
    throw const AppException(message: 'ETA backend is not connected yet.');
  }

  @override
  Future<void> saveSettings(EtaAlertSettingsModel settings) {
    throw const AppException(message: 'ETA backend is not connected yet.');
  }

  @override
  Future<List<EtaAlertModel>> getAlerts(String passengerId) {
    throw const AppException(message: 'ETA backend is not connected yet.');
  }

  @override
  Future<void> createAlert(EtaAlertModel alert) {
    throw const AppException(message: 'ETA backend is not connected yet.');
  }
}
