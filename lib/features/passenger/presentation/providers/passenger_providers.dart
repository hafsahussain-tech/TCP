import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/supabase_provider.dart';
import '../../domain/entities/joined_transport_service.dart';

import '../../data/datasources/passenger_remote_data_source.dart';
import '../../data/repositories/passenger_repository_impl.dart';
import '../../domain/repositories/passenger_repository.dart';
import '../../domain/usecases/get_joined_services_usecase.dart';
import '../../domain/usecases/get_pickup_preference_usecase.dart';
import '../../domain/usecases/join_service_usecase.dart';
import '../../domain/usecases/leave_service_usecase.dart';
import '../../domain/usecases/update_pickup_preference_usecase.dart';

final passengerRemoteDataSourceProvider = Provider<PassengerRemoteDataSource>((
  ref,
) {
  return PassengerRemoteDataSourceImpl(ref.watch(supabaseClientProvider));
});

final passengerRepositoryProvider = Provider<PassengerRepository>((ref) {
  return PassengerRepositoryImpl(
    remoteDataSource: ref.watch(passengerRemoteDataSourceProvider),
  );
});

final joinServiceUseCaseProvider = Provider<JoinServiceUseCase>((ref) {
  return JoinServiceUseCase(ref.watch(passengerRepositoryProvider));
});

final getJoinedServicesUseCaseProvider = Provider<GetJoinedServicesUseCase>((
  ref,
) {
  return GetJoinedServicesUseCase(ref.watch(passengerRepositoryProvider));
});

final leaveServiceUseCaseProvider = Provider<LeaveServiceUseCase>((ref) {
  return LeaveServiceUseCase(ref.watch(passengerRepositoryProvider));
});

final updatePickupPreferenceUseCaseProvider =
    Provider<UpdatePickupPreferenceUseCase>((ref) {
      return UpdatePickupPreferenceUseCase(
        ref.watch(passengerRepositoryProvider),
      );
    });

final getPickupPreferenceUseCaseProvider = Provider<GetPickupPreferenceUseCase>(
  (ref) {
    return GetPickupPreferenceUseCase(ref.watch(passengerRepositoryProvider));
  },
);

final myJoinedServicesProvider =
    FutureProvider.autoDispose<List<JoinedTransportService>>((ref) async {
      final user = ref.watch(supabaseClientProvider).auth.currentUser;
      if (user == null) return [];
      return ref.watch(getJoinedServicesUseCaseProvider).call(user.id);
    });

final membershipEtaProvider = StreamProvider.autoDispose
    .family<Map<String, dynamic>?, String>((ref, membershipId) {
      return ref
          .watch(supabaseClientProvider)
          .from('membership_etas')
          .stream(primaryKey: ['membership_id'])
          .eq('membership_id', membershipId)
          .map((rows) => rows.isEmpty ? null : rows.first);
    });
