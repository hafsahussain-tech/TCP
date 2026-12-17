import '../../domain/entities/tracking_session.dart';

class TrackingSessionModel extends TrackingSession {
  const TrackingSessionModel({
    required super.driverId,
    required super.serviceId,
    required super.isSharing,
    super.startedAt,
    super.lastUpdatedAt,
  });

  factory TrackingSessionModel.fromJson(Map<String, dynamic> json) {
    return TrackingSessionModel(
      driverId: json['driver_id'] as String,
      serviceId: json['service_id'] as String,
      isSharing: json['is_sharing'] as bool,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      lastUpdatedAt: json['last_updated_at'] == null
          ? null
          : DateTime.parse(json['last_updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driver_id': driverId,
      'service_id': serviceId,
      'is_sharing': isSharing,
      'started_at': startedAt?.toIso8601String(),
      'last_updated_at': lastUpdatedAt?.toIso8601String(),
    };
  }
}
