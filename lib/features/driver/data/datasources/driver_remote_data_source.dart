import '../../../../core/errors/app_exception.dart';
import '../models/driver_profile_model.dart';
import '../models/vehicle_model.dart';
import '../models/transport_service_model.dart';

abstract class DriverRemoteDataSource {
  Future<DriverProfileModel> getDriverProfile(String driverId);

  Future<VehicleModel> createVehicle({
    required String driverId,
    required String vehicleName,
    required String vehicleType,
    required String registrationNumber,
  });

  Future<TransportServiceModel> createService({
    required String vehicleId,
    required String serviceName,
  });

  Future<void> startSharing(String serviceId);

  Future<void> pauseSharing(String serviceId);

  Future<void> stopAllSharing(String driverId);
}

class DriverRemoteDataSourceImpl implements DriverRemoteDataSource {
  @override
  Future<DriverProfileModel> getDriverProfile(String driverId) async {
    throw const AppException(message: 'Driver backend is not connected yet.');
  }

  @override
  Future<VehicleModel> createVehicle({
    required String driverId,
    required String vehicleName,
    required String vehicleType,
    required String registrationNumber,
  }) async {
    throw const AppException(message: 'Vehicle backend is not connected yet.');
  }

  @override
  Future<TransportServiceModel> createService({
    required String vehicleId,
    required String serviceName,
  }) async {
    throw const AppException(message: 'Service backend is not connected yet.');
  }

  @override
  Future<void> startSharing(String serviceId) async {
    throw const AppException(
      message: 'Location sharing backend is not connected yet.',
    );
  }

  @override
  Future<void> pauseSharing(String serviceId) async {
    throw const AppException(
      message: 'Location sharing backend is not connected yet.',
    );
  }

  @override
  Future<void> stopAllSharing(String driverId) async {
    throw const AppException(
      message: 'Location sharing backend is not connected yet.',
    );
  }
}
