import 'package:aqarat/features/layout/presentation/views/screens/home_view_new.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../lang/lang_keys.dart';
import '../../../profile/presentation/views/widgets/profile_view_body.dart';
import '../views/screens/booking_view.dart';
import '../views/screens/search_view.dart';
import 'layout_states.dart';

class LayoutCubit extends Cubit<LayoutStates> {
  LayoutCubit() : super(LayoutInitState());

  static LayoutCubit get(BuildContext context) => BlocProvider.of(context);

  static int pageIndex = 0;

  List<Widget> screens = [
    // const HomeView(),
    const HomeViewNew(),
    const SearchView(),
    const BookingView(),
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
            content: Text(LangKeys.exit.tr()),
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
