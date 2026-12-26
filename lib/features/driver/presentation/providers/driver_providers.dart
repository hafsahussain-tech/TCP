import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/driver_remote_data_source.dart';
import '../../data/repositories/driver_repository_impl.dart';
import '../../domain/repositories/driver_repository.dart';
import '../../domain/usecases/create_service_usecase.dart';
import '../../domain/usecases/create_vehicle_usecase.dart';
import '../../domain/usecases/get_driver_profile_usecase.dart';
import '../../domain/usecases/pause_sharing_usecase.dart';
import '../../domain/usecases/start_sharing_usecase.dart';
import '../../domain/usecases/stop_all_sharing_usecase.dart';
import '../../../../core/services/supabase_provider.dart';
import '../../domain/entities/vehicle.dart';
import '../../domain/usecases/get_vehicles_usecase.dart';
import '../../domain/entities/transport_service.dart';
import '../../domain/usecases/get_services_usecase.dart';

final driverRemoteDataSourceProvider = Provider<DriverRemoteDataSource>((ref) {
  return DriverRemoteDataSourceImpl(ref.watch(supabaseClientProvider));
});

final driverRepositoryProvider = Provider<DriverRepository>((ref) {
  return DriverRepositoryImpl(
    remoteDataSource: ref.watch(driverRemoteDataSourceProvider),
  );
});

final getDriverProfileUseCaseProvider = Provider<GetDriverProfileUseCase>((
  ref,
) {
  return GetDriverProfileUseCase(ref.watch(driverRepositoryProvider));
});

final createVehicleUseCaseProvider = Provider<CreateVehicleUseCase>((ref) {
  return CreateVehicleUseCase(ref.watch(driverRepositoryProvider));
});

final createServiceUseCaseProvider = Provider<CreateServiceUseCase>((ref) {
  return CreateServiceUseCase(ref.watch(driverRepositoryProvider));
});

final startSharingUseCaseProvider = Provider<StartSharingUseCase>((ref) {
  return StartSharingUseCase(ref.watch(driverRepositoryProvider));
});

final pauseSharingUseCaseProvider = Provider<PauseSharingUseCase>((ref) {
  return PauseSharingUseCase(ref.watch(driverRepositoryProvider));
});

final stopAllSharingUseCaseProvider = Provider<StopAllSharingUseCase>((ref) {
  return StopAllSharingUseCase(ref.watch(driverRepositoryProvider));
});

final getVehiclesUseCaseProvider = Provider<GetVehiclesUseCase>((ref) {
  return GetVehiclesUseCase(ref.watch(driverRepositoryProvider));
});

final myVehiclesProvider = FutureProvider.autoDispose<List<Vehicle>>((ref) async {
  final user = ref.watch(supabaseClientProvider).auth.currentUser;
  if (user == null) return [];
  return ref.watch(getVehiclesUseCaseProvider).call(user.id);
});

final getServicesUseCaseProvider = Provider<GetServicesUseCase>((ref) {
  return GetServicesUseCase(ref.watch(driverRepositoryProvider));
});

final myServicesProvider =
    FutureProvider.autoDispose<List<TransportService>>((ref) async {
  final user = ref.watch(supabaseClientProvider).auth.currentUser;
  if (user == null) return [];
  return ref.watch(getServicesUseCaseProvider).call(user.id);
});