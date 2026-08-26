import 'package:aqarat/features/categories/presentation/views/categories_view.dart';
import 'package:aqarat/features/category_properties/presentation/views/category_properties_view.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/popular_home_details_view.dart';
import 'package:aqarat/features/popular_homes/presentation/views/popular_homes_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:page_transition/page_transition.dart';

import '../../../features/auth/login/presentation/views/login/login_view.dart';
import '../../../features/auth/register/presentation/views/register/register_view.dart';
import '../../../features/auth/verify_email/presentation/views/verify_email/verify_email_view.dart';
import '../../../features/layout/presentation/views/layout_view.dart';
import '../../../features/onboarding/presentation/views/onboarding/onboarding_view.dart';
import '../../../features/profile/presentation/views/profile_view.dart';
import '../../../features/splash/presentation/views/splash/splash_view.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static Route? generateRoute(RouteSettings settings) {
    PageTransition transition<T extends Cubit<Object>>({
      required Widget screen,
      T? cubit,
      Object? arguments,
      PageTransitionType type = PageTransitionType.fade,
      Duration duration = const Duration(milliseconds: 200),
      Alignment alignment = Alignment.center,
    }) {
      final child = cubit != null
          ? BlocProvider<T>(create: (context) => cubit, child: screen)
          : screen;

      return PageTransition(
        child: child,
        type: type,
        duration: duration,
        alignment: alignment,
        settings: settings,
      );
    }

    switch (settings.name) {
      case Routes.splash:
        return transition(screen: const SplashView());
      case Routes.onboarding:
        return transition(screen: const OnboardingView());
      case Routes.login:
        return transition(screen: const LoginView());
      case Routes.register:
        return transition(screen: const RegisterView());
      case Routes.verifyEmail:
        return transition(screen: const VerifyEmailView());
      case Routes.home:
        return transition(screen: const LayoutView());
      case Routes.layout:
        return transition(screen: const LayoutView());
      case Routes.profile:
        return transition(screen: const ProfileView());
      case Routes.popularHomeDetails:
        return transition(
          screen: const PopularHomeDetailsView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.popularHomes:
        return transition(
          screen: const PopularHomesView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.categories:
        return transition(
          screen: const CategoriesView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.categoryProperties:
        return transition(
          screen: const CategoryPropertiesView(),
          type: PageTransitionType.rightToLeft,
        );
      default:
        return null;
    }
  }
}