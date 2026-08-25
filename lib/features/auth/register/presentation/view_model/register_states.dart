import 'package:aqarat/features/auth/register/data/models/register_model.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final RegisterModel registerModel;
  RegisterSuccess(this.registerModel);

}

class RegisterError extends RegisterState {
  final String message;

  RegisterError(this.message);
}

class RegisterTogglePassword extends RegisterState {
  final bool obscure;

  RegisterTogglePassword(this.obscure);
}
