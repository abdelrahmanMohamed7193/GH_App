import 'package:aqarat/core/app_services/local_services/cache_helper.dart';
import 'package:aqarat/core/constants/app_assets.dart';
import 'package:aqarat/features/onboarding/data/models/onboarding_data.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'onboarding_states.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingInitial());

  final PageController pageController = PageController();
  int currentPage = 0;

  final List<OnboardingData> pages = const [
    OnboardingData(
      imagePath: AppAssets.onboardingResidential,
      titleKey: LangKeys.onboardingResidentialTitle,
      subTitleKey: LangKeys.onboardingResidentialSubtitle,
    ),
    OnboardingData(
      imagePath: AppAssets.onboardingWorkspace,
      titleKey: LangKeys.onboardingWorkspaceTitle,
      subTitleKey: LangKeys.onboardingWorkspaceSubtitle,
    ),
    OnboardingData(
      imagePath: AppAssets.onboardingInvestment,
      titleKey: LangKeys.onboardingInvestmentTitle,
      subTitleKey: LangKeys.onboardingInvestmentSubtitle,
    ),
  ];

  bool get isLastPage => currentPage == pages.length - 1;

  void onPageChanged(int index) {
    currentPage = index;
    emit(OnboardingPageChanged(index));
  }

  void nextPage() {
    if (isLastPage) return;
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> completeOnboarding() async {
    await CacheHelper.saveData(key: 'hasSeenOnBoarding', value: true);
    emit(OnboardingCompleted());
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
