class RouteEstimate {
  final double distanceMeters;
  final int durationSeconds;
  final DateTime estimatedArrivalAt;

  const RouteEstimate({
    required this.distanceMeters,
    required this.durationSeconds,
    required this.estimatedArrivalAt,
  });
}
