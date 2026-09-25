import 'package:aqarat/core/app_services/local_services/cache_helper.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/language_toggle_switch.dart';
import 'package:aqarat/core/widgets/profile_avatar.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileNameAndNotificationIcon extends StatelessWidget {
  const ProfileNameAndNotificationIcon({super.key});

  String _getUserName(BuildContext context) {
    // Try to get from ProfileCubit first
    try {
      final profileModel = context.read<ProfileCubit>().profileModel;
      if (profileModel?.fullName != null && profileModel!.fullName!.trim().isNotEmpty) {
        return profileModel.fullName!.trim();
      }
      if (profileModel?.email != null && profileModel?.email?.trim().isNotEmpty == true) {
        // Fallback to email prefix if name not available
        return profileModel!.email!.split('@').first;
      }
    } catch (_) {}

    // Fallback to CacheHelper
    final candidates = [
      CacheHelper.getData(key: 'userName'),
      CacheHelper.getData(key: 'user_name'),
      CacheHelper.getData(key: 'name'),
      CacheHelper.getData(key: 'fullName'),
      CacheHelper.getData(key: 'userFullName'),
    ];
    for (final value in candidates) {
      if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return 'Abdelrahman';
  }

  @override
  Widget build(BuildContext context) {
    final userName = _getUserName(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              const ProfileAvatar(size: 44, borderWidth: 2),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.tr(LangKeys.welcomeBack),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '$userName 👋',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: AppColors.textPrimary,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        const LanguageToggleSwitch(),
      ],
    );
  }
}
