import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_services/local_services/cache_helper.dart';
import '../../../../../core/app_services/local_services/cache_token.dart';
import '../../data/models/register_model.dart';
import '../../data/repos/register_repos.dart';
import 'register_states.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.registerRepo) : super(RegisterInitial());

  RegisterRepo? registerRepo;

  static RegisterCubit get(context) => BlocProvider.of(context);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    emit(RegisterTogglePassword(obscurePassword));
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword = !obscureConfirmPassword;
    emit(RegisterTogglePassword(obscureConfirmPassword));
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }

  RegisterModel? registerModel;

  Future<void> register({
    required String name,
    required String email,
    required String password,

  }) async {
    emit(RegisterLoading());
    FormData formData = FormData.fromMap({
      "fullName": name,
      "email": email,
      "password": password,
    });
    final result = await registerRepo!.register(data: formData);
    return result.fold(
      (failure) {
        emit(RegisterError(failure.errMessage));
      },
      (data) async {
        registerModel = data;
        emit(RegisterSuccess(data));
        CacheHelper.saveData(key: "userEmail", value: email);
        clearControllers();
      },
    );
  }

  void clearControllers() {
    nameController.clear();
    passwordController.clear();
    emailController.clear();
    emit(RegisterInitial());
  }

  Future<void> cacheUserInfo({required String token ,
    required String phone ,
    required int id ,
    required String email,
    required String name,
  })
  async {
    await CacheTokenManger.saveUserToken(token);
    CacheHelper.saveData(key: "userPhone", value: phone);
    CacheHelper.saveData(key: "userId", value: id);
    CacheHelper.saveData(key: "userEmail", value: email);
    CacheHelper.saveData(key: "userName", value: name);
  }

}
