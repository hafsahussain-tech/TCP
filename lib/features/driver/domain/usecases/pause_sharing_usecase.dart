import '../repositories/driver_repository.dart';

class PauseSharingUseCase {
  final DriverRepository repository;

  const PauseSharingUseCase(this.repository);

  Future<void> call(String serviceId, {required bool paused}) {
    return repository.pauseSharing(serviceId, paused: paused);
  }
}
