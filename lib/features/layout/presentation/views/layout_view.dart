import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/log_util.dart';
import 'package:aqarat/core/shared_cubits/lang_cubit/lang_cubit.dart';
import 'package:aqarat/features/layout/presentation/views/widgets/bottom_navigation_bar_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/profile_name_and_notification_icon.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_services/local_services/cache_token.dart';
import '../view_model/layout_cubit.dart';
import '../view_model/layout_states.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileCubit>(
      create: (context) => getIt<ProfileCubit>()..getProfileData(),
      child: BlocBuilder<LanguageCubit, Locale>(
        builder: (context, locale) {
          return BlocBuilder<LayoutCubit, LayoutStates>(
            builder: (context, state) {
              logSuccess(CacheTokenManger.userToken.toString());
              var layoutCubit = LayoutCubit.get(context);
              return PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, result) async {
                  layoutCubit.onPopInvoked(didPop, context);
                },
                child: Scaffold(
                  backgroundColor: AppColors.primarySoft,
                  appBar: AppBar(
                    scrolledUnderElevation: 0,
                    automaticallyImplyLeading: false,
                    elevation: 0,
                    backgroundColor: AppColors.primarySoft,
                    foregroundColor: AppColors.primarySoft,
                    title: const ProfileNameAndNotificationIcon(),
                  ),
                  body: Container(
                    color: AppColors.primarySoft,
                    // IndexedStack keeps every tab mounted, so switching tabs
                    // no longer disposes their State/Cubits and coming back
                    // shows the cached data instantly without refetching.
                    child: IndexedStack(
                      index: LayoutCubit.pageIndex,
                      children: layoutCubit.screens,
                    ),
                  ),
                  bottomNavigationBar: const BottomNavigationBarWidget(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
