import '../repositories/passenger_repository.dart';

class LeaveServiceUseCase {
  final PassengerRepository repository;

  const LeaveServiceUseCase(this.repository);

  Future<void> call(String serviceId) {
    return repository.leaveService(serviceId);
  }
}
