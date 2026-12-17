import '../entities/location_point.dart';
import '../repositories/location_repository.dart';

class GetLatestLocationUseCase {
  final LocationRepository repository;

  const GetLatestLocationUseCase(this.repository);

  Future<LocationPoint?> call(String serviceId) {
    return repository.getLatestLocation(serviceId);
  }
}
