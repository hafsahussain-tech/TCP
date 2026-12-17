import '../entities/tracking_overview.dart';

abstract class TrackingRepository {
  Future<TrackingOverview?> getTrackingOverview(String serviceId);

  Stream<TrackingOverview?> watchTrackingOverview(String serviceId);
}
