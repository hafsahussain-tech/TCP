import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/screens/splash_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/signup_screen.dart';
import '../../features/authentication/presentation/screens/forgot_password_screen.dart';
import '../../features/shared/domain/models/tcp_screen_data.dart';
import '../../features/shared/presentation/screens/tcp_screens.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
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
    ...TcpScreenData.all
        .where(
          (screen) =>
              screen.path != '/signup' && screen.path != '/forgot-password',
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
