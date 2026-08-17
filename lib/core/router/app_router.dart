import 'package:flutter/material.dart';

import '../../../features/auth/login/presentation/views/login/login_view.dart';
import '../../../features/auth/register/presentation/views/register/register_view.dart';
import '../../../features/onboarding/presentation/views/onboarding/onboarding_view.dart';
import '../../../features/splash/presentation/views/splash/splash_view.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashView());

      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingView());

      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginView());

      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterView());
      default:
        return MaterialPageRoute(builder: (_) => const SplashView());
    }
  }
}
