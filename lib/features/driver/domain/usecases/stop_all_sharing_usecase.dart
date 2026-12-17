import '../repositories/driver_repository.dart';

class StopAllSharingUseCase {
  final DriverRepository repository;

  const StopAllSharingUseCase(this.repository);

  Future<void> call(String driverId) {
    return repository.stopAllSharing(driverId);
  }
}
