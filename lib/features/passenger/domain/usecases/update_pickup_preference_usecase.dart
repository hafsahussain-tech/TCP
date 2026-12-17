import '../entities/pickup_preference.dart';
import '../repositories/passenger_repository.dart';

class UpdatePickupPreferenceUseCase {
  final PassengerRepository repository;

  const UpdatePickupPreferenceUseCase(this.repository);

  Future<void> call(PickupPreference preference) {
    return repository.updatePickupPreference(preference);
  }
}
