import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/supabase_provider.dart';

import '../../data/datasources/location_remote_data_source.dart';
import '../../data/repositories/location_repository_impl.dart';
import '../../data/services/location_permission_service.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/usecases/estimate_route_usecase.dart';
import '../../domain/usecases/get_latest_location_usecase.dart';
import '../../domain/usecases/publish_location_usecase.dart';
import '../../domain/usecases/start_location_sharing_usecase.dart';
import '../../domain/usecases/stop_location_sharing_usecase.dart';
import '../../domain/usecases/watch_location_usecase.dart';
import '../../domain/entities/location_point.dart';

final locationRemoteDataSourceProvider = Provider<LocationRemoteDataSource>((
  ref,
) {
  return LocationRemoteDataSourceImpl(ref.watch(supabaseClientProvider));
});

final locationPermissionServiceProvider = Provider<LocationPermissionService>((
  ref,
) {
  return LocationPermissionServiceImpl();
});

final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepositoryImpl(
    remoteDataSource: ref.watch(locationRemoteDataSourceProvider),
  );
});

final startLocationSharingUseCaseProvider =
    Provider<StartLocationSharingUseCase>((ref) {
      return StartLocationSharingUseCase(ref.watch(locationRepositoryProvider));
    });

final stopLocationSharingUseCaseProvider = Provider<StopLocationSharingUseCase>(
  (ref) {
    return StopLocationSharingUseCase(ref.watch(locationRepositoryProvider));
  },
);

final publishLocationUseCaseProvider = Provider<PublishLocationUseCase>((ref) {
  return PublishLocationUseCase(ref.watch(locationRepositoryProvider));
});

final getLatestLocationUseCaseProvider = Provider<GetLatestLocationUseCase>((
  ref,
) {
  return GetLatestLocationUseCase(ref.watch(locationRepositoryProvider));
});

final watchLocationUseCaseProvider = Provider<WatchLocationUseCase>((ref) {
  return WatchLocationUseCase(ref.watch(locationRepositoryProvider));
});

final estimateRouteUseCaseProvider = Provider<EstimateRouteUseCase>((ref) {
  return EstimateRouteUseCase(ref.watch(locationRepositoryProvider));
});

final liveLocationProvider = StreamProvider.autoDispose
    .family<LocationPoint?, String>((ref, vehicleId) {
      return ref.watch(watchLocationUseCaseProvider).call(vehicleId);
    });