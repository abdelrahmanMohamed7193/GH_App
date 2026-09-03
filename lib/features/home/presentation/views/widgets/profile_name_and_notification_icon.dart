import 'package:aqarat/core/widgets/language_toggle_switch.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:badges/badges.dart' as badges;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ProfileNameAndNotificationIcon extends StatelessWidget {
  const ProfileNameAndNotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            _AppBarIconButton(icon: Icons.person_2, onTap: () {}),
            const Gap(8),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
              child: Text(
                context.tr(LangKeys.realEstate),
                style: AppTextStyles.subtitle1,
              ),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const LanguageToggleSwitch(),
            SizedBox(width: 14.w),
            badges.Badge(
              position: badges.BadgePosition.topEnd(top: 2.h, end: 2.w),
              showBadge: true,
              badgeContent: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Text(
                  '5',
                  key: const ValueKey<int>(5),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textWhite,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              child: _AppBarIconButton(
                icon: Icons.notifications_outlined,
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _AppBarIconButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: AppColors.primarySoft,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.12),
            width: 1.w,
          ),
        ),
        child: Icon(icon, size: 22.sp, color: AppColors.primary),
      ),
    );
  }
}
