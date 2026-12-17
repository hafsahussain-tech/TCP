import '../entities/eta_alert.dart';
import '../repositories/eta_repository.dart';

class CreateEtaAlertUseCase {
  final EtaRepository repository;

  const CreateEtaAlertUseCase(this.repository);

  Future<void> call(EtaAlert alert) {
    return repository.createAlert(alert);
  }
}
