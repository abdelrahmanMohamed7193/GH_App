import 'package:aqarat/core/app_services/local_services/cache_helper.dart';
import 'package:aqarat/core/constants/app_assets.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/core/shared_cubits/lang_cubit/lang_cubit.dart';
import 'package:aqarat/core/theme/app_text_styles.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LanguageSelectionView extends StatelessWidget {
  const LanguageSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: BlocBuilder<LanguageCubit, Locale>(
            builder: (context, locale) {
              return Column(
                children: [
                  const Spacer(),
                  Container(
                    width: 90.w,
                    height: 90.w,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.language,
                      size: 44.sp,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    LangKeys.chooseLanguage.tr(),
                    style: AppTextStyles.h2,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    LangKeys.chooseLanguageSubtitle.tr(),
                    style: AppTextStyles.body2,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.h),
                  _buildLanguageCard(
                    context: context,
                    locale: const Locale('ar'),
                    currentLocale: locale,
                    label: LangKeys.arabic.tr(),
                    flagAsset: AppAssets.flagEgypt,
                  ),
                  SizedBox(height: 16.h),
                  _buildLanguageCard(
                    context: context,
                    locale: const Locale('en'),
                    currentLocale: locale,
                    label: LangKeys.english.tr(),
                    flagAsset: AppAssets.flagUSA,
                  ),
                  const Spacer(),
                  CustomButton(
                    text: LangKeys.continuee.tr(),
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        CacheHelper.hasSeenOnboarding
                            ? Routes.login
                            : Routes.onboarding,
                      );
                    },
                  ),
                  SizedBox(height: 32.h),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageCard({
    required BuildContext context,
    required Locale locale,
    required Locale currentLocale,
    required String label,
    required String flagAsset,
  }) {
    final bool isSelected = currentLocale.languageCode == locale.languageCode;

    return InkWell(
      onTap: () {
        context.read<LanguageCubit>().changeLanguage(context, locale);
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySoft : AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.divider,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: AppColors.softShadow,
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.divider),
                boxShadow: AppColors.softShadow,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: SvgPicture.asset(
                  flagAsset,
                  width: 60.w,
                  height: 42.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 24.sp,
              color: isSelected ? AppColors.primary : AppColors.textHint,
            ),
          ],
        ),
      ),
    );
  }
}
