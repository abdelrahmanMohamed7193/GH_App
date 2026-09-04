import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/theme/app_text_styles.dart';
import 'package:aqarat/features/onboarding/data/models/onboarding_data.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPageWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _OnboardingImageFrame(imagePath: data.imagePath),
          SizedBox(height: 36.h),
          Text(
            context.tr(data.titleKey),
            textAlign: TextAlign.center,
            style: AppTextStyles.h2.copyWith(height: 1.35),
          ),
          SizedBox(height: 12.h),
          Text(
            context.tr(data.subTitleKey),
            textAlign: TextAlign.center,
            style: AppTextStyles.body2.copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}

class _OnboardingImageFrame extends StatelessWidget {
  final String imagePath;

  const _OnboardingImageFrame({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    final size = 300.w;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(color: AppColors.surface, width: 6.w),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryLight,
            blurRadius: 10.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          width: size,
          height: size,
        ),
      ),
    );
  }
}
