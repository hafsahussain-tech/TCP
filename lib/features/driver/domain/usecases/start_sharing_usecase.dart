import '../repositories/driver_repository.dart';

class StartSharingUseCase {
  final DriverRepository repository;

  const StartSharingUseCase(this.repository);

  Future<void> call(String serviceId) {
    return repository.startSharing(serviceId);
  }
}
