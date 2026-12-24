import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import '../../features/authentication/presentation/screens/splash_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/signup_screen.dart';
import '../../features/authentication/presentation/screens/forgot_password_screen.dart';
import '../../features/authentication/presentation/screens/role_selection_screen.dart';
import '../../features/authentication/presentation/screens/reset_password_screen.dart';
import '../../features/shared/domain/models/tcp_screen_data.dart';
import '../../features/shared/presentation/screens/tcp_screens.dart';

const _publicRoutes = [
  '/',
  '/login',
  '/signup',
  '/forgot-password',
  '/reset-password',
];

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    final loggedIn = Supabase.instance.client.auth.currentSession != null;

    final location = state.matchedLocation;

    if (!loggedIn) {
      if (_publicRoutes.contains(location)) {
        return null;
      }

      return '/';
    }

    if (location == '/reset-password') {
      return null;
    }

    if (location == '/login' ||
        location == '/signup' ||
        location == '/forgot-password') {
      return '/';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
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
    ...TcpScreenData.all
        .where(
          (screen) =>
              screen.path != '/signup' &&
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
