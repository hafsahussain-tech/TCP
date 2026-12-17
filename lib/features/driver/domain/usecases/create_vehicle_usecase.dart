import '../entities/vehicle.dart';
import '../repositories/driver_repository.dart';

class CreateVehicleUseCase {
  final DriverRepository repository;

  const CreateVehicleUseCase(this.repository);

  Future<Vehicle> call({
    required String driverId,
    required String vehicleName,
    required String vehicleType,
    required String registrationNumber,
  }) {
    return repository.createVehicle(
      driverId: driverId,
      vehicleName: vehicleName,
      vehicleType: vehicleType,
      registrationNumber: registrationNumber,
    );
  }
}
