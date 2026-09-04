import 'package:aqarat/core/constants/app_assets.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/theme/app_text_styles.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingHeader extends StatelessWidget {
  final bool isLastPage;
  final VoidCallback onSkip;

  const OnboardingHeader({
    super.key,
    required this.isLastPage,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
      child: SizedBox(
        height: 80.h,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Image.asset(AppAssets.logo, height: 70.h, fit: BoxFit.contain),
            if (!isLastPage)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: onSkip,
                  child: Text(
                    context.tr(LangKeys.skip),
                    style: AppTextStyles.subtitle2.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
