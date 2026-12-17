import '../entities/transport_service.dart';
import '../repositories/driver_repository.dart';

class CreateServiceUseCase {
  final DriverRepository repository;

  const CreateServiceUseCase(this.repository);

  Future<TransportService> call({
    required String vehicleId,
    required String serviceName,
  }) {
    return repository.createService(
      vehicleId: vehicleId,
      serviceName: serviceName,
    );
  }
}
