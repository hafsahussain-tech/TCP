import '../../../../core/errors/app_exception.dart';
import '../models/location_point_model.dart';
import '../models/route_estimate_model.dart';
import '../models/tracking_session_model.dart';

abstract class LocationRemoteDataSource {
  Future<void> startSharing(String driverId, String serviceId);

  Future<void> stopSharing(String serviceId);

  Future<void> publishLocation(String serviceId, LocationPointModel location);

  Future<LocationPointModel?> getLatestLocation(String serviceId);

  Stream<LocationPointModel> watchLocation(String serviceId);

  Future<RouteEstimateModel> estimateRoute(
    LocationPointModel origin,
    LocationPointModel destination,
  );

  Future<TrackingSessionModel?> getTrackingSession(String serviceId);
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  @override
  Future<void> startSharing(String driverId, String serviceId) {
    throw const AppException(message: 'Location backend is not connected yet.');
  }

  @override
  Future<void> stopSharing(String serviceId) {
    throw const AppException(message: 'Location backend is not connected yet.');
  }

  @override
  Future<void> publishLocation(String serviceId, LocationPointModel location) {
    throw const AppException(message: 'Location backend is not connected yet.');
  }

  @override
  Future<LocationPointModel?> getLatestLocation(String serviceId) {
    throw const AppException(message: 'Location backend is not connected yet.');
  }

  @override
  Stream<LocationPointModel> watchLocation(String serviceId) {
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
  Future<TrackingSessionModel?> getTrackingSession(String serviceId) {
    throw const AppException(message: 'Location backend is not connected yet.');
  }
}
