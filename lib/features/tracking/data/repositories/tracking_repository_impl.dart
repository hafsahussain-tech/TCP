import '../../domain/entities/tracking_overview.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../datasources/tracking_remote_data_source.dart';

class TrackingRepositoryImpl implements TrackingRepository {
  final TrackingRemoteDataSource remoteDataSource;

  const TrackingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<TrackingOverview?> getTrackingOverview(String serviceId) {
    return remoteDataSource.getTrackingOverview(serviceId);
  }

  @override
  Stream<TrackingOverview?> watchTrackingOverview(String serviceId) {
    return remoteDataSource.watchTrackingOverview(serviceId);
  }
}
