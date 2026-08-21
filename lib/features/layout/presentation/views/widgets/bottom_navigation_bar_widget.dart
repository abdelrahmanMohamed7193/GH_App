import 'package:aqarat/features/layout/presentation/views/widgets/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../lang/lang_keys.dart';
import '../../view_model/layout_cubit.dart';
import '../../view_model/layout_states.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutCubit, LayoutStates>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            boxShadow: AppColors.softShadow,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: BottomNavigationBar(
              currentIndex: LayoutCubit.pageIndex,
              onTap: (index) {
                context.read<LayoutCubit>().changeBottomNav(index, context);
              },
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedItemColor: AppColors.success,
              unselectedItemColor: AppColors.grey50,
              backgroundColor: AppColors.primaryDark,
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
                fontFamily: 'Cairo',
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12.sp,
                fontFamily: 'Cairo',
              ),
              items: [
                TabItemBuilder.buildTabItem(
                    icon: AppAssets.home,
                    title: LangKeys.home,
                    index: 0,
                    currentIndex: LayoutCubit.pageIndex
                ),
                TabItemBuilder.buildTabItem(
                    icon: AppAssets.search,
                    title: LangKeys.search,
                    index: 1,
                    currentIndex: LayoutCubit.pageIndex
                ),
                // TabItemBuilder.buildTabItem(
                //   icon: SvgImages.sessions,
                //   title: LangKeys.sessions,
                //   index: 2,
                //     currentIndex: LayoutCubit.pageIndex
                // ),
                TabItemBuilder.buildTabItem(
                    icon: AppAssets.bookings,
                    title: LangKeys.bookings,
                    index: 2,
                    currentIndex: LayoutCubit.pageIndex
                ),
                TabItemBuilder.buildTabItem(
                    icon: AppAssets.profile,
                    title: LangKeys.profile,
                    index: 3,
                    currentIndex: LayoutCubit.pageIndex
                ),
              ],
            ),
          ),
        );
      },
    );
  }


}