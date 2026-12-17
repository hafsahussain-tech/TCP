import '../entities/location_point.dart';
import '../repositories/location_repository.dart';

class PublishLocationUseCase {
  final LocationRepository repository;

  const PublishLocationUseCase(this.repository);

  Future<void> call(String serviceId, LocationPoint location) {
    return repository.publishLocation(serviceId, location);
  }
}
