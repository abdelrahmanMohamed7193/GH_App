import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/onboarding/presentation/views/widgets/onboarding_footer.dart';
import 'package:aqarat/features/onboarding/presentation/views/widgets/onboarding_header.dart';
import 'package:aqarat/features/onboarding/presentation/views/widgets/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../view_model/onboarding_cubit.dart';
import '../../view_model/onboarding_states.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: BlocListener<OnboardingCubit, OnboardingState>(
        listener: (context, state) {
          if (state is OnboardingCompleted) {
            context.pushReplacementNamed(Routes.login);
          }
        },
        child: const _OnboardingBody(),
      ),
    );
  }
}

class _OnboardingBody extends StatelessWidget {
  const _OnboardingBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                SizedBox(height: 8.h),
                OnboardingHeader(
                  isLastPage: cubit.isLastPage,
                  onSkip: cubit.completeOnboarding,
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
                OnboardingFooter(
                  pageController: cubit.pageController,
                  pageCount: cubit.pages.length,
                  isLastPage: cubit.isLastPage,
                  onPressed: cubit.isLastPage
                      ? cubit.completeOnboarding
                      : cubit.nextPage,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
