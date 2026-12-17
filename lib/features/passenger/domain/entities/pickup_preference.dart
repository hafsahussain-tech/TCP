class PickupPreference {
  final String passengerId;
  final String serviceId;
  final String pickupAddress;
  final double latitude;
  final double longitude;
  final int etaAlertMinutes;

  const PickupPreference({
    required this.passengerId,
    required this.serviceId,
    required this.pickupAddress,
    required this.latitude,
    required this.longitude,
    required this.etaAlertMinutes,
  });
}
