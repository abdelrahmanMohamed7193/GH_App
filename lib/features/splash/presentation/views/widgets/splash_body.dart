import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.secondaryLight, AppColors.primaryLight],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
                width: 170.w,
                height: 170.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF0D3B29),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.secondary, width: 2.7.w),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    AppAssets.logo,
                    fit: BoxFit.cover,
                    width: 170.w,
                    height: 170.w,
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 800.ms)
              .scale(begin: const Offset(0.5, 0.5)),
          SizedBox(height: 24.h),
          Text(
                'عقاراتك المثالية',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                  fontFamily: 'Cairo',
                ),
              )
              .animate()
              .fadeIn(delay: 300.ms, duration: 600.ms)
              .slideY(begin: 0.3),
          SizedBox(height: 8.h),
          Text(
                'هنقدملك العقار المناسب',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.textWhite.withValues(alpha: 0.85),
                  fontFamily: 'Cairo',
                ),
              )
              .animate()
              .fadeIn(delay: 500.ms, duration: 600.ms)
              .slideY(begin: 0.3),
        ],
      ),
    );
  }
}
