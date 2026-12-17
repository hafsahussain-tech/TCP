abstract class NotificationPermissionService {
  Future<bool> requestPermission();
  Future<bool> get hasPermission;
}

class NotificationPermissionServiceImpl
    implements NotificationPermissionService {
  @override
  Future<bool> requestPermission() async {
    // Platform notification permission will be implemented
    // after selecting and configuring the notification package.
    return false;
  }

  @override
  Future<bool> get hasPermission async {
    return false;
  }
}
