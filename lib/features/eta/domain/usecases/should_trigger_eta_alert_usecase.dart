import '../entities/eta_alert_settings.dart';

class ShouldTriggerEtaAlertUseCase {
  const ShouldTriggerEtaAlertUseCase();

  bool call({
    required int estimatedArrivalMinutes,
    required EtaAlertSettings settings,
  }) {
    if (!settings.isEnabled || estimatedArrivalMinutes < 0) {
      return false;
    }

    return estimatedArrivalMinutes <= settings.alertBeforeMinutes;
  }
}
