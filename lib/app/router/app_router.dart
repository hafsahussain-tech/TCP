import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import '../../features/authentication/presentation/screens/splash_screen.dart';
import '../../features/authentication/presentation/screens/welcome_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/signup_screen.dart';
import '../../features/authentication/presentation/screens/forgot_password_screen.dart';
import '../../features/authentication/presentation/screens/role_selection_screen.dart';
import '../../features/authentication/presentation/screens/reset_password_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/shared/domain/models/tcp_screen_data.dart';
import '../../features/shared/presentation/screens/tcp_screens.dart';

const _publicRoutes = [
  '/',
  '/login',
  '/signup',
  '/forgot-password',
  '/reset-password',
  '/welcome',
];

const _driverRoutes = {
  '/driver-home',
  '/driver-home-offline',
  '/create-vehicle',
  '/edit-vehicle',
  '/my-vehicles',
  '/create-service',
  '/my-services',
  '/service-details',
  '/join-code',
  '/driver-live-tracking',
  '/pause-service',
  '/stop-sharing',
  '/driver-location-unavailable',
};

const _passengerRoutes = {
  '/passenger-home',
  '/join-service',
  '/join-invalid',
  '/join-success',
  '/joined-services',
  '/passenger-service-details',
  '/passenger-live-map',
  '/pickup-point',
  '/eta-settings',
  '/tracking-status',
  '/access-denied',
};

const _replacedRoutes = {
  '/tracking-status': '/joined-services',
  '/driver-live-tracking': '/driver-home',
  '/driver-home-offline': '/driver-home',
  '/stop-sharing': '/driver-home',
  '/driver-location-unavailable': '/driver-home',
  '/pause-service': '/my-services',
};

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) async {
    final client = Supabase.instance.client;
    final session = client.auth.currentSession;
    final location = state.matchedLocation;

    if (session == null) {
      if (_publicRoutes.contains(location)) {
        return null;
      }
      return '/';
    }

    final replacement = _replacedRoutes[location];
    if (replacement != null) return replacement;

    if (location == '/reset-password') {
      return null;
    }

    final needsRole =
        _driverRoutes.contains(location) ||
        _passengerRoutes.contains(location) ||
        location == '/role-selection' ||
        location == '/login' ||
        location == '/signup' ||
        location == '/forgot-password' ||
        location == '/welcome';

    if (!needsRole) {
      return null;
    }

    try {
      final profile = await client
          .from('profiles')
          .select('role')
          .eq('id', session.user.id)
          .maybeSingle();

      final role = profile?['role']?.toString().toLowerCase();

      if (role != 'driver' && role != 'passenger') {
        if (location == '/role-selection') return null;
        return '/role-selection';
      }

      final homeRoute = role == 'driver' ? '/driver-home' : '/passenger-home';

      if (location == '/role-selection' ||
          location == '/login' ||
          location == '/signup' ||
          location == '/forgot-password' ||
          location == '/welcome') {
        return homeRoute;
      }

      if (_driverRoutes.contains(location) && role != 'driver') {
        return homeRoute;
      }

      if (_passengerRoutes.contains(location) && role != 'passenger') {
        return homeRoute;
      }

      return null;
    } catch (_) {
      return '/error';
    }
  },
  routes: [
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      name: 'forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/reset-password',
      name: 'reset-password',
      builder: (context, state) => const ResetPasswordScreen(),
    ),
    GoRoute(
      path: '/role-selection',
      name: 'role-selection',
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: '/edit-profile',
      name: 'edit-profile',
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: '/change-password',
      name: 'change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    ...TcpScreenData.all
        .where(
          (screen) =>
              screen.path != '/signup' &&
              screen.path != '/edit-profile' &&
              screen.path != '/forgot-password' &&
              screen.path != '/role-selection',
        )
        .map(
          (screen) => GoRoute(
            path: screen.path,
            name: screen.path.replaceFirst('/', ''),
            builder: (context, state) => TcpFeatureScreen(data: screen),
          ),
        ),
  ],
);
