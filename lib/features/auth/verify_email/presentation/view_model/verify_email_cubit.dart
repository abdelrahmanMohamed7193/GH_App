import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_services/local_services/cache_helper.dart';
import '../../../../../core/app_services/local_services/cache_token.dart';
import '../../data/repos/verify_email_repos.dart';
import 'verify_email_states.dart';

class VerifyEmailCubit extends Cubit<VerifyEmailState> {
  VerifyEmailCubit(this.verifyEmailRepo) : super(VerifyEmailInitial());

  final VerifyEmailRepo verifyEmailRepo;

  static VerifyEmailCubit get(BuildContext context) => BlocProvider.of(context);

  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    emailController.dispose();
    return super.close();
  }

  Future<void> verifyEmail({required String email, required String code}) async {
    emit(VerifyEmailLoading());
    final result = await verifyEmailRepo.verifyEmail(email: email, code: code);
    result.fold(
      (failure) {
        emit(VerifyEmailError(failure.errMessage));
      },
      (data) async {
        emit(VerifyEmailSuccess(data));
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

  Future<void> resendCode({required String email}) async {
    emit(ResendCodeLoading());
    final result = await verifyEmailRepo.resendCode(email: email);
    result.fold(
      (failure) {
        emit(ResendCodeError(failure.errMessage));
      },
      (message) {
        emit(ResendCodeSuccess(message));
      },
    );
  }
}
