import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/tracking_remote_data_source.dart';
import '../../data/repositories/tracking_repository_impl.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../../domain/usecases/get_tracking_overview_usecase.dart';
import '../../domain/usecases/watch_tracking_overview_usecase.dart';

final trackingRemoteDataSourceProvider = Provider<TrackingRemoteDataSource>((
  ref,
) {
  return TrackingRemoteDataSourceImpl();
});

final trackingRepositoryProvider = Provider<TrackingRepository>((ref) {
  return TrackingRepositoryImpl(
    remoteDataSource: ref.watch(trackingRemoteDataSourceProvider),
  );
});

final getTrackingOverviewUseCaseProvider = Provider<GetTrackingOverviewUseCase>(
  (ref) {
    return GetTrackingOverviewUseCase(ref.watch(trackingRepositoryProvider));
  },
);

final watchTrackingOverviewUseCaseProvider =
    Provider<WatchTrackingOverviewUseCase>((ref) {
      return WatchTrackingOverviewUseCase(
        ref.watch(trackingRepositoryProvider),
      );
    });
