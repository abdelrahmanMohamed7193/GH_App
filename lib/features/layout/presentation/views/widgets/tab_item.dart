import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';


class TabItemBuilder {
  static BottomNavigationBarItem buildTabItem({
    required String icon,
    required String title,
    required int index,
    required int currentIndex,
  }) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        icon,
        width: 24.w,
        height: 24.h,
        colorFilter: ColorFilter.mode(
          currentIndex == index ? AppColors.primary : AppColors.grey500,
          BlendMode.srcIn,
        ),
      ),
      activeIcon: SvgPicture.asset(
        icon,
        width: 24.w,
        height: 24.h,
        colorFilter: ColorFilter.mode(
          AppColors.primary,
          BlendMode.srcIn,
        ),
      ),
      label: title.tr(),
    );
  }
}