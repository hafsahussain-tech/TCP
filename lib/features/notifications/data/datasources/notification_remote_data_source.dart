import '../../../../core/errors/app_exception.dart';
import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications(String userId);
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead(String userId);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  @override
  Future<List<NotificationModel>> getNotifications(String userId) {
    throw const AppException(
      message: 'Notification backend is not connected yet.',
    );
  }

  @override
  Future<void> markAsRead(String notificationId) {
    throw const AppException(
      message: 'Notification backend is not connected yet.',
    );
  }

  @override
  Future<void> markAllAsRead(String userId) {
    throw const AppException(
      message: 'Notification backend is not connected yet.',
    );
  }
}
