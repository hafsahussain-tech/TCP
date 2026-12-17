import '../repositories/location_repository.dart';

class StopLocationSharingUseCase {
  final LocationRepository repository;

  const StopLocationSharingUseCase(this.repository);

  Future<void> call(String serviceId) {
    return repository.stopSharing(serviceId);
  }
}
