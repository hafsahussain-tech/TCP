import '../../domain/entities/eta_alert_settings.dart';

class EtaAlertSettingsModel extends EtaAlertSettings {
  const EtaAlertSettingsModel({
    required super.passengerId,
    required super.serviceId,
    required super.alertBeforeMinutes,
    super.isEnabled,
  });

  factory EtaAlertSettingsModel.fromJson(Map<String, dynamic> json) {
    return EtaAlertSettingsModel(
      passengerId: json['passenger_id'] as String,
      serviceId: json['service_id'] as String,
      alertBeforeMinutes: json['alert_before_minutes'] as int,
      isEnabled: json['is_enabled'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'passenger_id': passengerId,
      'service_id': serviceId,
      'alert_before_minutes': alertBeforeMinutes,
      'is_enabled': isEnabled,
    };
  }
}
