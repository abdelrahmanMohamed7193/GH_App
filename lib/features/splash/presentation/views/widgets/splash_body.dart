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
                width: 180.w,
                height: 180.w,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.primary, AppColors.primaryDark],
                  ),
                  // color: AppColors.textWhite,
                  borderRadius: BorderRadius.circular(30.r),
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.black.withValues(alpha: 0.2),
                  //     blurRadius: 20,
                  //     offset: const Offset(0, 10),
                  //   ),
                  // ],
                ),
                child: Center(
                  child: SizedBox(
                    width: 180.w,
                    height: 180.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30.r),
                      child: Image.asset(
                        AppAssets.logo,
                        fit: BoxFit.cover,
                        width: 180.w,
                        height: 180.w,
                      ),
                    ),
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 800.ms)
              .scale(begin: const Offset(0.5, 0.5)),
          SizedBox(height: 24.h),
          Text(
                'عقاراتك المثاليه',
                style: TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                  // color: AppColors.primaryDark,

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
                  fontSize: 18.sp,
                  color: AppColors.textWhite.withValues(alpha: 0.8),
                  // color: AppColors.primaryDark.withValues(alpha: 0.8),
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
