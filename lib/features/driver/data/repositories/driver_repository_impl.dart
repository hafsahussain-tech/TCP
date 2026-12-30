import '../../domain/entities/driver_profile.dart';
import '../../domain/entities/vehicle.dart';
import '../../domain/entities/transport_service.dart';
import '../../domain/repositories/driver_repository.dart';
import '../datasources/driver_remote_data_source.dart';

class DriverRepositoryImpl implements DriverRepository {
  final DriverRemoteDataSource remoteDataSource;

  const DriverRepositoryImpl({required this.remoteDataSource});

  @override
  Future<DriverProfile> getDriverProfile(String driverId) {
    return remoteDataSource.getDriverProfile(driverId);
  }

  @override
  Future<Vehicle> createVehicle({
    required String driverId,
    required String vehicleName,
    required String vehicleType,
    required String registrationNumber,
  }) {
    return remoteDataSource.createVehicle(
      driverId: driverId,
      vehicleName: vehicleName,
      vehicleType: vehicleType,
      registrationNumber: registrationNumber,
    );
  }

  @override
  Future<List<Vehicle>> getVehicles(String driverId) {
    return remoteDataSource.getVehicles(driverId);
  }

  @override
  Future<TransportService> createService({
    required String vehicleId,
    required String serviceName,
  }) {
    return remoteDataSource.createService(
      vehicleId: vehicleId,
      serviceName: serviceName,
    );
  }

  @override
  Future<List<TransportService>> getServices(String driverId) {
    return remoteDataSource.getServices(driverId);
  }

  @override
  Future<void> startSharing(String serviceId) {
    return remoteDataSource.startSharing(serviceId);
  }

  @override
  Future<void> pauseSharing(String serviceId, {required bool paused}) {
    return remoteDataSource.pauseSharing(serviceId, paused: paused);
  }

  @override
  Future<void> stopAllSharing(String driverId) {
    return remoteDataSource.stopAllSharing(driverId);
  }
}
