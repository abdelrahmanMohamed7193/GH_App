import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/features/auth/forget_password/presentation/views/forget_password_view.dart';
import 'package:aqarat/features/auth/reset_password/presentation/views/reset_password_view.dart';
import 'package:aqarat/features/company_formation/presentation/views/company_formation_view.dart';
import 'package:aqarat/features/company_services/presentation/views/all_company_services_view.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/views/fav_view.dart';
import 'package:aqarat/features/home/presentation/views/special_offers_view.dart';
// import 'package:aqarat/features/home/presentation/views/special_offers_view/fav_view.dart';
import 'package:aqarat/features/hotel_rooms/presentation/views/hotel_rooms_view.dart';
import 'package:aqarat/features/list_property/presentation/views/views/list_property_view.dart';
import 'package:aqarat/features/my_bookings/presentation/view_model/my_bookings_cubit.dart';
import 'package:aqarat/features/my_bookings/presentation/views/my_bookings_view.dart';
import 'package:aqarat/features/popular_homes/presentation/views/popular_homes_view.dart';
import 'package:aqarat/features/real_estate/presentation/views/real_estate_view.dart';
import 'package:aqarat/features/student_housing/presentation/views/student_housing_view.dart';
import 'package:aqarat/features/workspaces/presentation/views/workspaces_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:page_transition/page_transition.dart';

import '../../../features/auth/login/presentation/views/login/login_view.dart';
import '../../../features/auth/register/presentation/views/register/register_view.dart';
import '../../../features/auth/verify_email/presentation/views/verify_email/verify_email_view.dart';
import '../../../features/language/presentation/views/language/language_selection_view.dart';
import '../../../features/layout/presentation/views/layout_view.dart';
import '../../../features/onboarding/presentation/views/onboarding/onboarding_view.dart';
import '../../../features/profile/presentation/views/profile_view.dart';
import '../../../features/splash/presentation/views/splash/splash_view.dart';
// import '../../features/company_services/presentation/views/all_company_services_viewta/models/properties_model.dart';
import '../../features/properties/presentation/views/properties_view.dart';
import '../../features/properties_details/presentation/views/properties_details_view.dart';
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
      case Routes.language:
        return transition(screen: const LanguageSelectionView());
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
        final args = settings.arguments as Map<String, dynamic>;

        final int propertyId = args['propertyId'] as int;

        return transition(
          screen: PropertiesDetailsView(propertyId: propertyId),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.properties:
        final args = settings.arguments as Map<String, dynamic>?;
        final String categoryName =
            args?['categoryName'] as String? ?? 'All Properties';
        final String value = args?['value'] as String? ?? '';
        return transition(
          screen: PropertiesView(categoryName: categoryName, value: value),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.popularHomes:
        return transition(
          screen: const PopularHomesView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.forgetPassword:
        return transition(
          screen: const ForgetPasswordView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.resetPassword:
        return transition(
          screen: const ResetPasswordView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.allCompanyServices:
        return transition(
          screen: const AllCompanyServicesView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.realEstate:
        final args = settings.arguments;
        bool showOffersOnly = false;
        if (args is Map && args['showOffersOnly'] == true) {
          showOffersOnly = true;
        } else if (args is bool && args == true) {
          showOffersOnly = true;
        }
        return transition(
          screen: RealEstateView(showOffersOnly: showOffersOnly),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.specialOffers:
        return transition(
          screen: const SpecialOffersView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.hotelRooms:
        return transition(
          screen: const HotelRoomsView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.studentHousing:
        return transition(
          screen: const StudentHousingView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.workspaces:
        return transition(
          screen: const WorkspacesView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.companyFormation:
        return transition(
          screen: const CompanyFormationView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.listProperty:
        return transition(
          screen: const ListPropertyView(),
          type: PageTransitionType.rightToLeft,
        );
      case Routes.myBookings:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<MyBookingsCubit>()..getMyBookings(),
            child: const MyBookingsView(isEmbeddedInBottomNav: false),
          ),
          settings: settings,
        );
      case Routes.favorites:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<FavCubit>.value(
            value: getIt<FavCubit>(),
            child: const FavView(),
          ),
          settings: settings,
        );
      case Routes.categoryProperties:
        return transition(
          screen: const RealEstateView(),
          type: PageTransitionType.rightToLeft,
        );
      default:
        return null;
    }
  }
}
