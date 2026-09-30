import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_assets.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Container(
        //   width: 110.w,
        //   height: 110.w,
        //   padding: EdgeInsets.all(12.w),
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(24.r),
        //     boxShadow: [
        //       BoxShadow(
        //         color: Colors.black.withValues(alpha: 0.08),
        //         blurRadius: 16,
        //         offset: const Offset(0, 6),
        //       ),
        //     ],
        //   ),
        //   child: Image.asset(
        //     AppAssets.logo,
        //     fit: BoxFit.contain,
        //   ),
        // ),
        Image.asset(
          AppAssets.logo,
          fit: BoxFit.contain,
          width: 120.w,
          height: 120.w,
        ),
        SizedBox(height: 20.h),
        Text(
          context.tr(LangKeys.welcomeBack),
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          context.tr(LangKeys.loginToContinue),
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.textSecondary,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}
