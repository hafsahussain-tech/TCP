import '../../../../core/errors/app_exception.dart';
import '../models/driver_profile_model.dart';
import '../models/vehicle_model.dart';
import '../models/transport_service_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show PostgrestException, SupabaseClient;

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

  Future<List<VehicleModel>> getVehicles(String driverId);

  Future<List<TransportServiceModel>> getServices(String driverId);

  Future<void> startSharing(String serviceId);
  
  Future<void> pauseSharing(String serviceId, {required bool paused});

  Future<void> stopAllSharing(String driverId);
}

class DriverRemoteDataSourceImpl implements DriverRemoteDataSource {
  final SupabaseClient client;
  const DriverRemoteDataSourceImpl(this.client);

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
    try {
      final row = await client
          .from('vehicles')
          .insert({
            'driver_id': driverId,
            'vehicle_name': vehicleName.trim(),
            'vehicle_type': vehicleType.trim(),
            'registration_number': registrationNumber.trim(),
          })
          .select()
          .single();
      return VehicleModel.fromJson(row);
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<List<VehicleModel>> getVehicles(String driverId) async {
    try {
      final rows = await client
          .from('vehicles')
          .select()
          .eq('driver_id', driverId)
          .order('created_at', ascending: false);
      return rows.map(VehicleModel.fromJson).toList();
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<TransportServiceModel> createService({
    required String vehicleId,
    required String serviceName,
  }) async {
    try {
      final row = await client
          .from('services')
          .insert({
            'vehicle_id': vehicleId,
            'service_name': serviceName.trim(),
          })
          .select()
          .single();
      return TransportServiceModel.fromJson(row);
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<List<TransportServiceModel>> getServices(String driverId) async {
    try {
      final rows = await client
          .from('services')
          .select('*, vehicles!inner(driver_id), memberships(count)')
          .eq('vehicles.driver_id', driverId)
          .eq('memberships.status', 'active')
          .order('created_at', ascending: false);
      return rows.map(TransportServiceModel.fromJson).toList();
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<void> startSharing(String serviceId) async {
    throw const AppException(
      message: 'Location sharing backend is not connected yet.',
    );
  }

  @override
  Future<void> pauseSharing(String serviceId, {required bool paused}) async {
    try {
      await client
          .from('services')
          .update({'is_active': !paused})
          .eq('id', serviceId)
          .select()
          .single();
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<void> stopAllSharing(String driverId) async {
    throw const AppException(
      message: 'Location sharing backend is not connected yet.',
    );
  }
}
