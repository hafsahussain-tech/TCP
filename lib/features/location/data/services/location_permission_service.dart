abstract class LocationPermissionService {
  Future<bool> requestPermission();
  Future<bool> get hasPermission;
}

class LocationPermissionServiceImpl implements LocationPermissionService {
  @override
  Future<bool> requestPermission() async {
    // Actual GPS permission will be implemented after
    // selecting and configuring the location package.
    return false;
  }

  @override
  Future<bool> get hasPermission async {
    return false;
  }
}
