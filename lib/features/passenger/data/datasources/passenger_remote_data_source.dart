import 'package:supabase_flutter/supabase_flutter.dart'
    show PostgrestException, SupabaseClient;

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
  final SupabaseClient client;
  const PassengerRemoteDataSourceImpl(this.client);

  @override
  Future<JoinedTransportServiceModel> joinService(
    String passengerId,
    String joinCode,
  ) async {
    try {
      final result = Map<String, dynamic>.from(
        await client.rpc('join_service', params: {'p_code': joinCode}) as Map,
      );

      if (result['success'] != true) {
        throw AppException(message: result['message'] as String);
      }

      final services = await getJoinedServices(passengerId);
      return services.firstWhere(
        (service) => service.serviceId == result['service_id'],
      );
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<List<JoinedTransportServiceModel>> getJoinedServices(
    String passengerId,
  ) async {
    try {
      final rows = await client.rpc('get_joined_services') as List;
      return rows
          .map(
            (row) => JoinedTransportServiceModel.fromJson(
              Map<String, dynamic>.from(row as Map),
            ),
          )
          .toList();
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<void> leaveService(String serviceId) {
    throw const AppException(message: 'Leave service is not connected yet.');
  }

  @override
  Future<void> updatePickupPreference(PickupPreferenceModel preference) {
    throw const AppException(message: 'Pickup point is not connected yet.');
  }

  @override
  Future<PickupPreferenceModel?> getPickupPreference(String serviceId) {
    throw const AppException(message: 'Pickup point is not connected yet.');
  }
}