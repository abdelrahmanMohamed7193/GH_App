import 'package:aqarat/features/auth/login/data/models/login_model.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginModel loginModel;
  LoginSuccess(this.loginModel);
}

class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
}

class LoginTogglePassword extends LoginState {
  final bool obscure;
  LoginTogglePassword(this.obscure);
}

class LoginUnverifiedEmailState extends LoginState {
  final String message;
  LoginUnverifiedEmailState(this.message);
}
