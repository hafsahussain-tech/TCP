import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/tracking_overview.dart';

abstract class TrackingRemoteDataSource {
  Future<TrackingOverview?> getTrackingOverview(String serviceId);

  Stream<TrackingOverview?> watchTrackingOverview(String serviceId);
}

class TrackingRemoteDataSourceImpl implements TrackingRemoteDataSource {
  @override
  Future<TrackingOverview?> getTrackingOverview(String serviceId) async {
    throw const AppException(message: 'Tracking backend is not connected yet.');
  }

  @override
  Stream<TrackingOverview?> watchTrackingOverview(String serviceId) {
    return Stream.error(
      const AppException(
        message: 'Live tracking backend is not connected yet.',
      ),
    );
  }
}
