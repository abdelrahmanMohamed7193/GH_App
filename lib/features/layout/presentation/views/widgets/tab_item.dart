import 'package:aqarat/core/constants/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TabItemBuilder {
  static BottomNavigationBarItem buildTabItem({
    required BuildContext context,
    required String icon,
    required String title,
    required int index,
    required int currentIndex,
  }) {
    final isSelected = index == currentIndex;

    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        icon,
        width: 24.w,
        height: 24.h,
        colorFilter: ColorFilter.mode(
          isSelected ? AppColors.secondary : AppColors.onPrimary.withValues(alpha: 0.6),
          BlendMode.srcIn,
        ),
      ),
      activeIcon: SvgPicture.asset(
        icon,
        width: 24.w,
        height: 24.h,
        colorFilter: const ColorFilter.mode(
          AppColors.secondary,
          BlendMode.srcIn,
        ),
      ),
      label: context.tr(title),
    );
  }
}