abstract class OnboardingState {}

class OnboardingInitial extends OnboardingState {}

class OnboardingPageChanged extends OnboardingState {
  final int pageIndex;

  OnboardingPageChanged(this.pageIndex);
}

class OnboardingCompleted extends OnboardingState {}
