import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../view_model/splash_cubit.dart';
import '../../view_model/splash_states.dart';
import '../widgets/splash_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..initSplash(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is SplashNavigateToLanguage) {
            Navigator.pushReplacementNamed(context, '/language');
          } else if (state is SplashNavigateToOnboarding) {
            Navigator.pushReplacementNamed(context, '/onboarding');
          } else if (state is SplashNavigateToLogin) {
            Navigator.pushReplacementNamed(context, '/login');
          } else if (state is SplashNavigateToHome) {
            Navigator.pushReplacementNamed(context, '/home');
          }
        },
        child: const Scaffold(
          body: SplashBody(),
        ),
      ),
    );
  }
}
