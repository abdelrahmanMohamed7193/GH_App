import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingFooter extends StatelessWidget {
  final PageController pageController;
  final int pageCount;
  final bool isLastPage;
  final VoidCallback onPressed;

  const OnboardingFooter({
    super.key,
    required this.pageController,
    required this.pageCount,
    required this.isLastPage,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SmoothPageIndicator(
            controller: pageController,
            count: pageCount,
            effect: ExpandingDotsEffect(
              dotHeight: 8.h,
              dotWidth: 8.w,
              expansionFactor: 3,
              spacing: 6.w,
              activeDotColor: AppColors.primary,
              dotColor: AppColors.grey300,
            ),
          ),
          SizedBox(height: 32.h),
          CustomButton(
            text: isLastPage
                ? context.tr(LangKeys.startNow)
                : context.tr(LangKeys.next),
            onPressed: onPressed,
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
