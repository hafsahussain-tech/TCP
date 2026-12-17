import '../../domain/entities/pickup_preference.dart';

class PickupPreferenceModel extends PickupPreference {
  const PickupPreferenceModel({
    required super.passengerId,
    required super.serviceId,
    required super.pickupAddress,
    required super.latitude,
    required super.longitude,
    required super.etaAlertMinutes,
  });

  factory PickupPreferenceModel.fromJson(Map<String, dynamic> json) {
    return PickupPreferenceModel(
      passengerId: json['passenger_id'] as String,
      serviceId: json['service_id'] as String,
      pickupAddress: json['pickup_address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      etaAlertMinutes: json['eta_alert_minutes'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'passenger_id': passengerId,
      'service_id': serviceId,
      'pickup_address': pickupAddress,
      'latitude': latitude,
      'longitude': longitude,
      'eta_alert_minutes': etaAlertMinutes,
    };
  }
}
