import '../entities/joined_transport_service.dart';
import '../repositories/passenger_repository.dart';

class JoinServiceUseCase {
  final PassengerRepository repository;

  const JoinServiceUseCase(this.repository);

  Future<JoinedTransportService> call(String passengerId, String joinCode) {
    return repository.joinService(passengerId, joinCode);
  }
}
