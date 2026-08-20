import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';
import 'package:badges/badges.dart' as badges;

import '../../../../../core/theme/app_text_styles.dart';

class ProfileNameAndNotificationIcon extends StatefulWidget {
  const ProfileNameAndNotificationIcon({super.key});

  @override
  State<ProfileNameAndNotificationIcon> createState() => _ProfileNameAndNotificationIconState();
}

class _ProfileNameAndNotificationIconState extends State<ProfileNameAndNotificationIcon> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.primarySoft,
              child: SvgPicture.asset(
                AppAssets.profile,
                width: 22.w,
                height: 22.w,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const Gap(8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                "عقارات",
                style: AppTextStyles.subtitle1,
              ),
            ),
          ],
        ),
        InkWell(
          onTap: () {
            // AppNav.customNavigator(
            //   context: context,
            //   screen: const NotificationView(),
            // );
          },
          child: badges.Badge(
            position: badges.BadgePosition.topEnd(top: 5.h, end: 10.h),
            showBadge: true,
            badgeContent: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                "5",
                key: ValueKey<int>(5),
                style:   TextStyle(color: Colors.white, fontSize: 10.sp),
              ),
            ),
            child: SvgPicture.asset(
              AppAssets.notify,
              colorFilter: const ColorFilter.mode(
                AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }
}