import 'package:geolocator/geolocator.dart';

enum LocationAccessStatus {
  granted,
  denied,
  permanentlyDenied,
  serviceDisabled,
}

abstract class LocationPermissionService {
  Future<bool> requestPermission();
  Future<bool> get hasPermission;

  Future<LocationAccessStatus> requestAccess();
  Future<bool> openAppSettings();
  Future<bool> openLocationSettings();
}

class LocationPermissionServiceImpl implements LocationPermissionService {
  @override
  Future<LocationAccessStatus> requestAccess() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return LocationAccessStatus.serviceDisabled;
    }

    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      return LocationAccessStatus.granted;
    }

    if (permission == LocationPermission.deniedForever) {
      return LocationAccessStatus.permanentlyDenied;
    }

    return LocationAccessStatus.denied;
  }

  @override
  Future<bool> requestPermission() async {
    final status = await requestAccess();
    return status == LocationAccessStatus.granted;
  }

  @override
  Future<bool> get hasPermission async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) return false;

    final permission = await Geolocator.checkPermission();

    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  @override
  Future<bool> openAppSettings() {
    return Geolocator.openAppSettings();
  }

  @override
  Future<bool> openLocationSettings() {
    return Geolocator.openLocationSettings();
  }
}
