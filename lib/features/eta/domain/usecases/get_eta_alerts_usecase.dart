import '../entities/eta_alert.dart';
import '../repositories/eta_repository.dart';

class GetEtaAlertsUseCase {
  final EtaRepository repository;

  const GetEtaAlertsUseCase(this.repository);

  Future<List<EtaAlert>> call(String passengerId) {
    return repository.getAlerts(passengerId);
  }
}
