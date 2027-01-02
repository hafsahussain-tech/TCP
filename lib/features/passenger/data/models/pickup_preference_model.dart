import '../../domain/entities/pickup_preference.dart';

class PickupPreferenceModel extends PickupPreference {
  const PickupPreferenceModel({
    required super.membershipId,
    required super.pickupAddress,
    required super.latitude,
    required super.longitude,
    super.etaAlertMinutes,
    super.alertEnabled,
  });

  factory PickupPreferenceModel.fromJson(Map<String, dynamic> json) {
    return PickupPreferenceModel(
      membershipId: json['membership_id'] as String,
      pickupAddress: json['pickup_address'] as String,
      latitude: (json['lat'] as num).toDouble(),
      longitude: (json['lng'] as num).toDouble(),
      etaAlertMinutes: json['alert_minutes'] as int,
      alertEnabled: json['alert_enabled'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'membership_id': membershipId,
      'pickup_address': pickupAddress,
      'lat': latitude,
      'lng': longitude,
      'alert_minutes': etaAlertMinutes,
      'alert_enabled': alertEnabled,
    };
  }
}