import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'onboarding_states.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingInitial());

  final PageController pageController = PageController();
  int currentPage = 0;

  final List<OnboardingData> pages = [
    OnboardingData(
      title: 'ابحث عن عقارك',
      subtitle: 'اكتشف آلاف العقارات للبيع والإيجار في مختلف المناطق',
      icon: Icons.search_rounded,
    ),
    OnboardingData(
      title: 'قارن واختر',
      subtitle: 'قارن بين العقارات واختر الأنسب لاحتياجاتك وميزانيتك',
      icon: Icons.compare_arrows_rounded,
    ),
    OnboardingData(
      title: 'تواصل مباشرة',
      subtitle: 'تواصل مباشرة مع المالكين والوسطاء العقاريين',
      icon: Icons.chat_rounded,
    ),
  ];

  void onPageChanged(int index) {
    currentPage = index;
    emit(OnboardingPageChanged(index));
  }

  void nextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skip() {
    pageController.jumpToPage(pages.length - 1);
  }

  void complete() {
    emit(OnboardingCompleted());
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final IconData icon;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
