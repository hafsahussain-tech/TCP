import '../entities/location_point.dart';
import '../repositories/location_repository.dart';

class WatchLocationUseCase {
  final LocationRepository repository;

  const WatchLocationUseCase(this.repository);

  Stream<LocationPoint?> call(String serviceId) {
    return repository.watchLocation(serviceId);
  }
}
