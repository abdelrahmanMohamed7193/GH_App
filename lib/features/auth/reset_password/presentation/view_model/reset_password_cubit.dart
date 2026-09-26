import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:aqarat/features/auth/reset_password/data/repos/reset_password_repo.dart';
import 'reset_password_states.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.resetPasswordRepo) : super(ResetPasswordInitial());

  final ResetPasswordRepo resetPasswordRepo;

  static ResetPasswordCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final TextEditingController codeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    codeController.dispose();
    passwordController.dispose();
    return super.close();
  }

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    emit(ResetPasswordLoading());
    final result = await resetPasswordRepo.resetPassword(
      email: email,
      code: code,
      newPassword: newPassword,
    );
    result.fold(
      (failure) => emit(ResetPasswordError(failure.errMessage)),
      (data) => emit(
        ResetPasswordSuccess(data.message ?? 'Password reset successfully'),
      ),
    );
  }
}
