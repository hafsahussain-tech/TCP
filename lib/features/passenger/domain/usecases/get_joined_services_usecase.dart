import '../entities/joined_transport_service.dart';
import '../repositories/passenger_repository.dart';

class GetJoinedServicesUseCase {
  final PassengerRepository repository;

  const GetJoinedServicesUseCase(this.repository);

  Future<List<JoinedTransportService>> call(String passengerId) {
    return repository.getJoinedServices(passengerId);
  }
}
