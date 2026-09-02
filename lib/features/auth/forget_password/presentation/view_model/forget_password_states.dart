import '../../data/models/forget_password_model.dart';

abstract class ForgetPasswordState {}

class ForgetPasswordInitial extends ForgetPasswordState {}

class ForgetPasswordLoading extends ForgetPasswordState {}

class ForgetPasswordSuccessState extends ForgetPasswordState {
  final ForgetPasswordModel forgetPasswordModel;
  ForgetPasswordSuccessState(this.forgetPasswordModel);
}

class ForgetPasswordError extends ForgetPasswordState {
  final String message;
  ForgetPasswordError(this.message);
}

