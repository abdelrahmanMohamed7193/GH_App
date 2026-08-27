import 'package:aqarat/core/constants/app_colors.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguageToggleSwitch extends StatelessWidget {
  const LanguageToggleSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        onTap: () async {
          if (context.locale.languageCode == 'ar') {
            await context.setLocale(const Locale('en'));
          } else {
            await context.setLocale(const Locale('ar'));
          }
        },
        child: Container(
          width: 80.w,
          height: 34.h,
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            color: AppColors.grey100,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: AppColors.grey200,
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              // Smooth sliding active highlight
              AnimatedAlign(
                alignment:
                    isArabic ? Alignment.centerLeft : Alignment.centerRight,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                child: Container(
                  width: 36.w,
                  height: 28.h,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),

              // Labels
              Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        'AR',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight:
                              isArabic ? FontWeight.bold : FontWeight.w600,
                          color: isArabic
                              ? Colors.white
                              : AppColors.textSecondary,
                          fontFamily: 'Cairo',
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'EN',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight:
                              !isArabic ? FontWeight.bold : FontWeight.w600,
                          color: !isArabic
                              ? Colors.white
                              : AppColors.textSecondary,
                          fontFamily: 'Cairo',
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
