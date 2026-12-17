import '../repositories/location_repository.dart';

class StartLocationSharingUseCase {
  final LocationRepository repository;

  const StartLocationSharingUseCase(this.repository);

  Future<void> call(String driverId, String serviceId) {
    return repository.startSharing(driverId, serviceId);
  }
}
