import 'package:go_router/go_router.dart';
import 'package:weather_stage_2_test/features/auth/presentation/pages/register_page.dart';
import 'package:weather_stage_2_test/features/auth/presentation/pages/verify_page.dart';

import 'package:weather_stage_2_test/features/splash/presentation/pages/splash_page.dart';
import 'package:weather_stage_2_test/features/auth/presentation/pages/login_page.dart';
import 'package:weather_stage_2_test/features/weather/presentation/pages/home_page.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashPage()),
      GoRoute(path: login, builder: (context, state) => const LoginPage()),
      GoRoute(path: home, builder: (context, state) => const HomePage()),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: verifyEmail,
        builder: (context, state) => const VerifyEmailPage(),
      ),
    ],
  );
}
