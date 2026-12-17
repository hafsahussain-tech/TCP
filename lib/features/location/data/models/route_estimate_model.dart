import '../../domain/entities/route_estimate.dart';

class RouteEstimateModel extends RouteEstimate {
  const RouteEstimateModel({
    required super.distanceMeters,
    required super.durationSeconds,
    required super.estimatedArrivalAt,
  });

  factory RouteEstimateModel.fromJson(Map<String, dynamic> json) {
    return RouteEstimateModel(
      distanceMeters: (json['distance_meters'] as num).toDouble(),
      durationSeconds: json['duration_seconds'] as int,
      estimatedArrivalAt: DateTime.parse(
        json['estimated_arrival_at'] as String,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'distance_meters': distanceMeters,
      'duration_seconds': durationSeconds,
      'estimated_arrival_at': estimatedArrivalAt.toIso8601String(),
    };
  }
}
