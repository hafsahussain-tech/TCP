import '../../domain/entities/app_user.dart';

String homeRouteFor(AppUser user) {
  switch (user.role) {
    case 'driver':
      return '/driver-home';
    case 'passenger':
      return '/passenger-home';
    default:
      return '/role-selection';
  }
}
