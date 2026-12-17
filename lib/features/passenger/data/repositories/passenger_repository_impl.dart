import '../../domain/entities/joined_transport_service.dart';
import '../../domain/entities/pickup_preference.dart';
import '../../domain/repositories/passenger_repository.dart';
import '../datasources/passenger_remote_data_source.dart';
import '../models/pickup_preference_model.dart';

class PassengerRepositoryImpl implements PassengerRepository {
  final PassengerRemoteDataSource remoteDataSource;

  const PassengerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<JoinedTransportService> joinService(
    String passengerId,
    String joinCode,
  ) {
    return remoteDataSource.joinService(passengerId, joinCode);
  }

  @override
  Future<List<JoinedTransportService>> getJoinedServices(String passengerId) {
    return remoteDataSource.getJoinedServices(passengerId);
  }

  @override
  Future<void> leaveService(String serviceId) {
    return remoteDataSource.leaveService(serviceId);
  }

  @override
  Future<void> updatePickupPreference(PickupPreference preference) {
    final model = PickupPreferenceModel(
      passengerId: preference.passengerId,
      serviceId: preference.serviceId,
      pickupAddress: preference.pickupAddress,
      latitude: preference.latitude,
      longitude: preference.longitude,
      etaAlertMinutes: preference.etaAlertMinutes,
    );

    return remoteDataSource.updatePickupPreference(model);
  }

  @override
  Future<PickupPreference?> getPickupPreference(String serviceId) {
    return remoteDataSource.getPickupPreference(serviceId);
  }
}
