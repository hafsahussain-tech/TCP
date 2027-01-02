class PickupPreference {
  final String membershipId;
  final String pickupAddress;
  final double latitude;
  final double longitude;
  final int etaAlertMinutes;
  final bool alertEnabled;

  const PickupPreference({
    required this.membershipId,
    required this.pickupAddress,
    required this.latitude,
    required this.longitude,
    this.etaAlertMinutes = 10,
    this.alertEnabled = true,
  });
}