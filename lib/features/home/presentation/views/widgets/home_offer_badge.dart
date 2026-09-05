import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/theme/app_text_styles.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeOfferBadge extends StatelessWidget {
  final double offerPercentage;

  const HomeOfferBadge({super.key, this.offerPercentage = 0.0});

  @override
  Widget build(BuildContext context) {
    final showDiscount = offerPercentage != 0.0;
    final String label = showDiscount
        ? context.tr(
            LangKeys.offerDiscount,
            namedArgs: {'percentage': _formatDiscount(offerPercentage)},
          )
        : context.tr(LangKeys.offerTag);

    return Container(
      padding: EdgeInsetsDirectional.only(
        start: 15.w,
        end: 14.w,
        top: 6.h,
        bottom: 1.5.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.accentRed,
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(22.r),
          bottomEnd: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentRed.withValues(alpha: 0.28),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: AppColors.textWhite,
          fontWeight: FontWeight.w700,
          fontSize: 10.sp,
          height: 1.1,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  String _formatDiscount(double value) {
    final double percentage = value >= 1 ? value : value * 100;
    return percentage.toStringAsFixed(0);
  }
}
