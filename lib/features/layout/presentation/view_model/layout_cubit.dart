import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/features/home/presentation/views/home_view.dart';
import 'package:aqarat/features/my_bookings/presentation/view_model/my_bookings_cubit.dart';
import 'package:aqarat/features/my_bookings/presentation/views/my_bookings_view.dart';
import 'package:aqarat/features/profile/presentation/views/widgets/profile_view_body.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'layout_states.dart';

class LayoutCubit extends Cubit<LayoutStates> {
  LayoutCubit() : super(LayoutInitState());

  static LayoutCubit get(BuildContext context) => BlocProvider.of(context);

  static int pageIndex = 0;

  List<Widget> screens = [
    const HomeView(),
    BlocProvider(
      create: (context) => getIt<MyBookingsCubit>()..getMyBookings(),
      child: const MyBookingsView(isEmbeddedInBottomNav: true),
    ),
    const ProfileViewBody(),
  ];

  void changeBottomNav(int index, BuildContext context) {
    pageIndex = index;
    emit(ChangeBottomNavState());
  }

  DateTime? _lastPressed;

  void onPopInvoked(bool didPop, BuildContext context) {
    if (didPop) {
      return;
    }
    if (pageIndex == 0) {
      DateTime now = DateTime.now();
      if (_lastPressed == null ||
          now.difference(_lastPressed!) > const Duration(seconds: 2)) {
        _lastPressed = now;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.tr(LangKeys.exit)),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        SystemNavigator.pop();
      }
    } else {
      changeBottomNav(0, context);
    }
  }
}
