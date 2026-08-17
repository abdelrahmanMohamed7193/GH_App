import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../view_model/onboarding_cubit.dart';
import '../../view_model/onboarding_states.dart';
import '../widgets/onboarding_page.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();
          final isLastPage = cubit.currentPage == cubit.pages.length - 1;

          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: TextButton(
                      onPressed: () => cubit.skip(),
                      child: Text(
                        'تخطي',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: cubit.pageController,
                      onPageChanged: cubit.onPageChanged,
                      itemCount: cubit.pages.length,
                      itemBuilder: (context, index) {
                        return OnboardingPageWidget(data: cubit.pages[index]);
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      children: [
                        SmoothPageIndicator(
                          controller: cubit.pageController,
                          count: cubit.pages.length,
                          effect: ExpandingDotsEffect(
                            dotHeight: 8.h,
                            dotWidth: 8.w,
                            expansionFactor: 3,
                            spacing: 6.w,
                            activeDotColor: AppColors.primary,
                            dotColor: AppColors.grey300,
                          ),
                        ),
                        SizedBox(height: 40.h),
                        CustomButton(
                          text: isLastPage ? 'ابدأ الآن' : 'التالي',
                          onPressed: () {
                            if (isLastPage) {
                              cubit.complete();
                              Navigator.pushReplacementNamed(context, '/login');
                            } else {
                              cubit.nextPage();
                            }
                          },
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
