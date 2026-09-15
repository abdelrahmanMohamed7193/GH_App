import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_services/local_services/cache_token.dart';
import 'splash_states.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  Future<void> initSplash() async {
    emit(SplashLoading());
    await Future.delayed(const Duration(seconds: 3));
    final token = await CacheTokenManger.getUserToken();
    if (token != null && token.isNotEmpty) {
      emit(SplashNavigateToHome());
    } else {
      emit(SplashNavigateToLanguage());
    }
  }
}
