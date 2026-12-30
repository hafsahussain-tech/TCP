import '../../domain/entities/location_point.dart';
import '../../domain/entities/route_estimate.dart';
import '../../domain/entities/tracking_session.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_remote_data_source.dart';
import '../models/location_point_model.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDataSource remoteDataSource;

  const LocationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> startSharing(String driverId, String serviceId) {
    return remoteDataSource.startSharing(driverId, serviceId);
  }

  @override
  Future<void> stopSharing(String serviceId) {
    return remoteDataSource.stopSharing(serviceId);
  }

  @override
  Future<void> publishLocation(String serviceId, LocationPoint location) {
    final model = LocationPointModel(
      latitude: location.latitude,
      longitude: location.longitude,
      accuracy: location.accuracy,
      heading: location.heading,
      speed: location.speed,
      recordedAt: location.recordedAt,
    );

    return remoteDataSource.publishLocation(serviceId, model);
  }

  @override
  Future<LocationPoint?> getLatestLocation(String serviceId) {
    return remoteDataSource.getLatestLocation(serviceId);
  }

  @override
  Stream<LocationPoint?> watchLocation(String serviceId) {
    return remoteDataSource.watchLocation(serviceId);
  }

  @override
  Future<RouteEstimate> estimateRoute(
    LocationPoint origin,
    LocationPoint destination,
  ) {
    final originModel = LocationPointModel(
      latitude: origin.latitude,
      longitude: origin.longitude,
      accuracy: origin.accuracy,
      heading: origin.heading,
      speed: origin.speed,
      recordedAt: origin.recordedAt,
    );

    final destinationModel = LocationPointModel(
      latitude: destination.latitude,
      longitude: destination.longitude,
      accuracy: destination.accuracy,
      heading: destination.heading,
      speed: destination.speed,
      recordedAt: destination.recordedAt,
    );

    return remoteDataSource.estimateRoute(originModel, destinationModel);
  }

  @override
  Future<TrackingSession?> getTrackingSession(String serviceId) {
    return remoteDataSource.getTrackingSession(serviceId);
  }
}
