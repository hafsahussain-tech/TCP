import 'package:supabase_flutter/supabase_flutter.dart'
    show PostgrestException, SupabaseClient;

import '../../../../core/errors/app_exception.dart';
import '../models/location_point_model.dart';
import '../models/route_estimate_model.dart';
import '../models/tracking_session_model.dart';

abstract class LocationRemoteDataSource {
  Future<void> startSharing(String driverId, String vehicleId);

  Future<void> stopSharing(String vehicleId);

  Future<void> publishLocation(String vehicleId, LocationPointModel location);

  Future<LocationPointModel?> getLatestLocation(String vehicleId);

  Stream<LocationPointModel> watchLocation(String vehicleId);

  Future<RouteEstimateModel> estimateRoute(
    LocationPointModel origin,
    LocationPointModel destination,
  );

  Future<TrackingSessionModel?> getTrackingSession(String vehicleId);
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final SupabaseClient client;

  const LocationRemoteDataSourceImpl(this.client);

  static const _table = 'latest_locations';

  @override
  Future<void> startSharing(String driverId, String vehicleId) {
    return _guard(() async {
      // Purani location saaf, taake wo "live" na lage
      await client.from(_table).upsert({
        'vehicle_id': vehicleId,
        'is_sharing': true,
        'lat': null,
        'lng': null,
        'accuracy_m': null,
        'heading': null,
        'speed': null,
        'recorded_at': null,
      });
    });
  }

  @override
  Future<void> stopSharing(String vehicleId) {
    return _guard(() async {
      await client
          .from(_table)
          .update({'is_sharing': false})
          .eq('vehicle_id', vehicleId);
    });
  }

  @override
  Future<void> publishLocation(String vehicleId, LocationPointModel location) {
    return _guard(() async {
      // Sirf tab update ho jab sharing on ho
      await client
          .from(_table)
          .update({
            'lat': location.latitude,
            'lng': location.longitude,
            'accuracy_m': location.accuracy,
            'heading': location.heading,
            'speed': location.speed,
            'recorded_at': location.recordedAt.toUtc().toIso8601String(),
          })
          .eq('vehicle_id', vehicleId)
          .eq('is_sharing', true);
    });
  }

  @override
  Future<LocationPointModel?> getLatestLocation(String vehicleId) {
    return _guard(() async {
      final row = await client
          .from(_table)
          .select()
          .eq('vehicle_id', vehicleId)
          .maybeSingle();

      if (row == null || row['is_sharing'] != true || row['lat'] == null) {
        return null;
      }

      return LocationPointModel(
        latitude: (row['lat'] as num).toDouble(),
        longitude: (row['lng'] as num).toDouble(),
        accuracy: (row['accuracy_m'] as num?)?.toDouble() ?? 0,
        heading: (row['heading'] as num?)?.toDouble() ?? 0,
        speed: (row['speed'] as num?)?.toDouble() ?? 0,
        recordedAt: DateTime.parse(row['recorded_at'] as String),
      );
    });
  }

  @override
  Stream<LocationPointModel> watchLocation(String vehicleId) {
    throw const AppException(
      message: 'Live location stream is not connected yet.',
    );
  }

  @override
  Future<RouteEstimateModel> estimateRoute(
    LocationPointModel origin,
    LocationPointModel destination,
  ) {
    throw const AppException(
      message: 'Route estimation service is not connected yet.',
    );
  }

  @override
  Future<TrackingSessionModel?> getTrackingSession(String vehicleId) {
    throw const AppException(message: 'Location backend is not connected yet.');
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }
}