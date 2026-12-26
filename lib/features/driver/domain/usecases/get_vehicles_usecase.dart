import '../entities/vehicle.dart';
import '../repositories/driver_repository.dart';

class GetVehiclesUseCase {
  final DriverRepository repository;

  const GetVehiclesUseCase(this.repository);

  Future<List<Vehicle>> call(String driverId) {
    return repository.getVehicles(driverId);
  }
}