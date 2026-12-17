import '../../domain/entities/tracking_overview.dart';
import '../../domain/entities/tracking_status.dart';

class TrackingOverviewModel extends TrackingOverview {
  const TrackingOverviewModel({
    required super.serviceId,
    required super.serviceName,
    required super.status,
    super.lastUpdatedAt,
    super.estimatedArrivalMinutes,
  });

  factory TrackingOverviewModel.fromJson(Map<String, dynamic> json) {
    final statusValue = json['status'] as String? ?? 'offline';

    final status = TrackingStatus.values.firstWhere(
      (value) => value.name == statusValue,
      orElse: () => TrackingStatus.offline,
    );

    return TrackingOverviewModel(
      serviceId: json['service_id'] as String,
      serviceName: json['service_name'] as String,
      status: status,
      lastUpdatedAt: json['last_updated_at'] == null
          ? null
          : DateTime.parse(json['last_updated_at'] as String),
      estimatedArrivalMinutes: (json['estimated_arrival_minutes'] as num?)
          ?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service_id': serviceId,
      'service_name': serviceName,
      'status': status.name,
      'last_updated_at': lastUpdatedAt?.toIso8601String(),
      'estimated_arrival_minutes': estimatedArrivalMinutes,
    };
  }
}
