import 'package:aqarat/core/constants/app_assets.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.logo,
          fit: BoxFit.contain,
          width: 105.w,
          height: 102.w,
        ),

        SizedBox(height: 10.h),
        Text(
          context.tr(LangKeys.createAccount),
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          context.tr(LangKeys.createAccountSubtitle),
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
