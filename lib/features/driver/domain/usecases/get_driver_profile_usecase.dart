import '../entities/driver_profile.dart';
import '../repositories/driver_repository.dart';

class GetDriverProfileUseCase {
  final DriverRepository repository;

  const GetDriverProfileUseCase(this.repository);

  Future<DriverProfile> call(String driverId) {
    return repository.getDriverProfile(driverId);
  }
}
