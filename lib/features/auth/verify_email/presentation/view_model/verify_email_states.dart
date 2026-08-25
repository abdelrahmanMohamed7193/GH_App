import 'package:aqarat/features/auth/verify_email/data/models/verify_email_model.dart';

abstract class VerifyEmailState {}

class VerifyEmailInitial extends VerifyEmailState {}

class VerifyEmailLoading extends VerifyEmailState {}

class VerifyEmailSuccess extends VerifyEmailState {
  final VerifyEmailModel verifyEmailModel;
  VerifyEmailSuccess(this.verifyEmailModel);
}

class VerifyEmailError extends VerifyEmailState {
  final String message;
  VerifyEmailError(this.message);
}
