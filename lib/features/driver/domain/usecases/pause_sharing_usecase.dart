import '../repositories/driver_repository.dart';

class PauseSharingUseCase {
  final DriverRepository repository;

  const PauseSharingUseCase(this.repository);

  Future<void> call(String serviceId) {
    return repository.pauseSharing(serviceId);
  }
}
