import 'tracking_status.dart';

class TrackingOverview {
  final String serviceId;
  final String serviceName;
  final TrackingStatus status;
  final DateTime? lastUpdatedAt;
  final double? estimatedArrivalMinutes;

  const TrackingOverview({
    required this.serviceId,
    required this.serviceName,
    required this.status,
    this.lastUpdatedAt,
    this.estimatedArrivalMinutes,
  });
}
