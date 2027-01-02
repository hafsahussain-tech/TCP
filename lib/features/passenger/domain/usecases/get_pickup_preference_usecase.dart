import '../entities/pickup_preference.dart';
import '../repositories/passenger_repository.dart';

class GetPickupPreferenceUseCase {
  final PassengerRepository repository;

  const GetPickupPreferenceUseCase(this.repository);

  Future<PickupPreference?> call(String membershipId) {
    return repository.getPickupPreference(membershipId);
  }
}