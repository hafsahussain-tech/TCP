import '../entities/tracking_overview.dart';
import '../repositories/tracking_repository.dart';

class GetTrackingOverviewUseCase {
  final TrackingRepository repository;

  const GetTrackingOverviewUseCase(this.repository);

  Future<TrackingOverview?> call(String serviceId) {
    return repository.getTrackingOverview(serviceId);
  }
}
