import '../entities/tracking_overview.dart';
import '../repositories/tracking_repository.dart';

class WatchTrackingOverviewUseCase {
  final TrackingRepository repository;

  const WatchTrackingOverviewUseCase(this.repository);

  Stream<TrackingOverview?> call(String serviceId) {
    return repository.watchTrackingOverview(serviceId);
  }
}
