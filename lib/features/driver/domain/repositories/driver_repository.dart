import '../entities/driver_profile.dart';
import '../entities/vehicle.dart';
import '../entities/transport_service.dart';

abstract class DriverRepository {
  Future<DriverProfile> getDriverProfile(String driverId);

  Future<Vehicle> createVehicle({
    required String driverId,
    required String vehicleName,
    required String vehicleType,
    required String registrationNumber,
  });

  Future<TransportService> createService({
    required String vehicleId,
    required String serviceName,
  });

  Future<List<Vehicle>> getVehicles(String driverId);

  Future<List<TransportService>> getServices(String driverId);

  Future<void> startSharing(String serviceId);

  Future<void> pauseSharing(String serviceId, {required bool paused});

  Future<void> stopAllSharing(String driverId);
}
