 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/forget_password_repo.dart';
import 'forget_password_states.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit(this.forgetPasswordRepo) : super(ForgetPasswordInitial());

  final ForgetPasswordRepo forgetPasswordRepo;

  static ForgetPasswordCubit get(BuildContext context) => BlocProvider.of(context);


  final TextEditingController emailController = TextEditingController();
  Future<void> sendPasswordResetEmail({required String email}) async {
    emit(ForgetPasswordLoading());
    final result = await forgetPasswordRepo.sendPasswordResetEmail(email: email);
    result.fold(
          (failure) {
        emit(ForgetPasswordError(failure.errMessage));
      },
          (message) {
        emit(ForgetPasswordError(message.toString()));
      },
    );
  }
}