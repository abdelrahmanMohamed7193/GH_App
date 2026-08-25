import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_services/local_services/cache_helper.dart';
import '../../../../../core/app_services/local_services/cache_token.dart';
import '../../data/repos/login_repos.dart';
import 'login_states.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginRepo) : super(LoginInitial());

  final LoginRepo loginRepo;

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurePassword = true;

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    emit(LoginTogglePassword(obscurePassword));
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    emit(LoginLoading());
    final result = await loginRepo.login(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
    result.fold(
      (failure) {
        emit(LoginError(failure.errMessage));
      },
      (data) async {
        emit(LoginSuccess(data));
        if (data.token != null) {
          await CacheTokenManger.saveUserToken(data.token!);
        }
        if (data.userId != null) {
          await CacheHelper.saveData(key: "userId", value: data.userId!);
        }
        if (data.email != null) {
          await CacheHelper.saveData(key: "userEmail", value: data.email!);
        }
        if (data.fullName != null) {
          await CacheHelper.saveData(key: "userName", value: data.fullName!);
        }
      },
    );
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
