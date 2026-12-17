class TrackingSession {
  final String driverId;
  final String serviceId;
  final bool isSharing;
  final DateTime? startedAt;
  final DateTime? lastUpdatedAt;

  const TrackingSession({
    required this.driverId,
    required this.serviceId,
    required this.isSharing,
    this.startedAt,
    this.lastUpdatedAt,
  });
}
