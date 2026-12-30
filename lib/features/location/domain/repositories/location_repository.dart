import '../entities/location_point.dart';
import '../entities/route_estimate.dart';
import '../entities/tracking_session.dart';

abstract class LocationRepository {
  Future<void> startSharing(String driverId, String serviceId);

  Future<void> stopSharing(String serviceId);

  Future<void> publishLocation(String serviceId, LocationPoint location);

  Future<LocationPoint?> getLatestLocation(String serviceId);

  Stream<LocationPoint?> watchLocation(String serviceId);

  Future<RouteEstimate> estimateRoute(
    LocationPoint origin,
    LocationPoint destination,
  );

  Future<TrackingSession?> getTrackingSession(String serviceId);
}
