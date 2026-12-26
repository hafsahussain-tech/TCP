import '../entities/transport_service.dart';
import '../repositories/driver_repository.dart';

class GetServicesUseCase {
  final DriverRepository repository;

  const GetServicesUseCase(this.repository);

  Future<List<TransportService>> call(String driverId) {
    return repository.getServices(driverId);
  }
}