import '../../../../core/errors/app_exception.dart';
import '../models/joined_transport_service_model.dart';
import '../models/pickup_preference_model.dart';

abstract class PassengerRemoteDataSource {
  Future<JoinedTransportServiceModel> joinService(
    String passengerId,
    String joinCode,
  );

  Future<List<JoinedTransportServiceModel>> getJoinedServices(
    String passengerId,
  );

  Future<void> leaveService(String serviceId);

  Future<void> updatePickupPreference(PickupPreferenceModel preference);

  Future<PickupPreferenceModel?> getPickupPreference(String serviceId);
}

class PassengerRemoteDataSourceImpl implements PassengerRemoteDataSource {
  @override
  Future<JoinedTransportServiceModel> joinService(
    String passengerId,
    String joinCode,
  ) {
    throw const AppException(
      message: 'Passenger backend is not connected yet.',
    );
  }

  @override
  Future<List<JoinedTransportServiceModel>> getJoinedServices(
    String passengerId,
  ) {
    throw const AppException(
      message: 'Passenger backend is not connected yet.',
    );
  }

  @override
  Future<void> leaveService(String serviceId) {
    throw const AppException(
      message: 'Passenger backend is not connected yet.',
    );
  }

  @override
  Future<void> updatePickupPreference(PickupPreferenceModel preference) {
    throw const AppException(
      message: 'Passenger backend is not connected yet.',
    );
  }

  @override
  Future<PickupPreferenceModel?> getPickupPreference(String serviceId) {
    throw const AppException(
      message: 'Passenger backend is not connected yet.',
    );
  }
}
