import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/layout/presentation/view_model/layout_cubit.dart';
import 'package:aqarat/features/layout/presentation/view_model/layout_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutCubit, LayoutStates>(
      builder: (context, state) {
        final currentIndex = LayoutCubit.pageIndex;
        final cubit = context.read<LayoutCubit>();

        return SafeArea(
          top: false,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            height: 60.h,
            decoration: BoxDecoration(
              color: const Color(0xFF223344),
              borderRadius: BorderRadius.circular(30.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: AppColors.grey200.withValues(alpha: 0.6),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  index: 0,
                  currentIndex: currentIndex,
                  activeIcon: Icons.home_rounded,
                  inactiveIcon: Icons.home_outlined,
                  onTap: () => cubit.changeBottomNav(0, context),
                ),
                _buildNavItem(
                  index: 1,
                  currentIndex: currentIndex,
                  activeIcon: Icons.search_rounded,
                  inactiveIcon: Icons.search_rounded,
                  onTap: () => cubit.changeBottomNav(1, context),
                ),
                _buildNavItem(
                  index: 2,
                  currentIndex: currentIndex,
                  activeIcon: Icons.calendar_month_rounded,
                  inactiveIcon: Icons.calendar_today_outlined,
                  onTap: () => cubit.changeBottomNav(2, context),
                ),
                _buildNavItem(
                  index: 3,
                  currentIndex: currentIndex,
                  activeIcon: Icons.person_rounded,
                  inactiveIcon: Icons.person_outline_rounded,
                  onTap: () => cubit.changeBottomNav(3, context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required int index,
    required int currentIndex,
    required IconData activeIcon,
    required IconData inactiveIcon,
    required VoidCallback onTap,
  }) {
    final isSelected = index == currentIndex;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56.w,
        height: 52.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : inactiveIcon,
              size: 24.sp,
              color: isSelected
                  ? AppColors.secondaryLight
                  : AppColors.background,
            ),
            SizedBox(height: 4.h),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: isSelected ? 16.w : 0,
              height: 3.h,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.secondaryLight
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(3.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
