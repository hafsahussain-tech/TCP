import 'package:flutter_riverpod/flutter_riverpod.dart';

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
  return PassengerRemoteDataSourceImpl();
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
