import '../../domain/entities/eta_alert.dart';
import '../../domain/entities/eta_alert_settings.dart';
import '../../domain/repositories/eta_repository.dart';
import '../datasources/eta_remote_data_source.dart';
import '../models/eta_alert_model.dart';
import '../models/eta_alert_settings_model.dart';

class EtaRepositoryImpl implements EtaRepository {
  final EtaRemoteDataSource remoteDataSource;

  const EtaRepositoryImpl({required this.remoteDataSource});

  @override
  Future<EtaAlertSettings?> getSettings(String passengerId, String serviceId) {
    return remoteDataSource.getSettings(passengerId, serviceId);
  }

  @override
  Future<void> saveSettings(EtaAlertSettings settings) {
    final model = EtaAlertSettingsModel(
      passengerId: settings.passengerId,
      serviceId: settings.serviceId,
      alertBeforeMinutes: settings.alertBeforeMinutes,
      isEnabled: settings.isEnabled,
    );

    return remoteDataSource.saveSettings(model);
  }

  @override
  Future<List<EtaAlert>> getAlerts(String passengerId) {
    return remoteDataSource.getAlerts(passengerId);
  }

  @override
  Future<void> createAlert(EtaAlert alert) {
    final model = EtaAlertModel(
      id: alert.id,
      passengerId: alert.passengerId,
      serviceId: alert.serviceId,
      estimatedArrivalMinutes: alert.estimatedArrivalMinutes,
      message: alert.message,
      createdAt: alert.createdAt,
    );

    return remoteDataSource.createAlert(model);
  }
}
