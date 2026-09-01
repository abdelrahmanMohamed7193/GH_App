import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import '../shared_cubits/lang_cubit/lang_cubit.dart';

class LanguageToggleSwitch extends StatelessWidget {
  const LanguageToggleSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, Locale>(
      builder: (context, state) {
        final isArabic = state.languageCode == 'ar';

        return Directionality(
          textDirection: TextDirection.ltr,
          child: GestureDetector(
            onTap: () => context.read<LanguageCubit>().toggleLanguage(context),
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
                  AnimatedAlign(
                    alignment: isArabic
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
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
                              fontWeight: !isArabic
                                  ? FontWeight.bold
                                  : FontWeight.w600,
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
      },
    );
  }
}
