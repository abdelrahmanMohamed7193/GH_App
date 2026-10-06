import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/language_toggle_switch.dart';
import 'package:aqarat/core/widgets/profile_avatar.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ProfileNameAndNotificationIcon extends StatelessWidget {
  const ProfileNameAndNotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final profileCubit = context.read<ProfileCubit>();
        final profileModel = profileCubit.profileModel;
        final bool isLoading = profileModel == null;

        final userName =
            (profileModel?.fullName != null &&
                profileModel!.fullName!.trim().isNotEmpty)
            ? profileModel.fullName!.trim()
            : (profileModel?.email != null &&
                  profileModel!.email!.trim().isNotEmpty)
            ? profileModel!.email!.split('@').first
            : 'User';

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
                        SizedBox(height: 2.h),
                        isLoading
                            ? Shimmer.fromColors(
                                baseColor: AppColors.surfaceVariant,
                                highlightColor: AppColors.surface,
                                child: Container(
                                  width: 110.w,
                                  height: 18.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                ),
                              )
                            : Text(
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
      },
    );
  }
}
