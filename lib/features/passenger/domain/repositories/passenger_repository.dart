import '../entities/joined_transport_service.dart';
import '../entities/pickup_preference.dart';

abstract class PassengerRepository {
  Future<JoinedTransportService> joinService(
    String passengerId,
    String joinCode,
  );

  Future<List<JoinedTransportService>> getJoinedServices(String passengerId);

  Future<void> leaveService(String serviceId);

  Future<void> updatePickupPreference(PickupPreference preference);

  Future<PickupPreference?> getPickupPreference(String membershipId); 
}