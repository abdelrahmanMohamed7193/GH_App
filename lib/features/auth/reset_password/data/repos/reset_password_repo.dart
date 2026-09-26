import 'package:aqarat/core/errors/failure.dart';
import 'package:aqarat/features/auth/reset_password/data/models/reset_password_model.dart';
import 'package:dartz/dartz.dart';

abstract class ResetPasswordRepo {
  Future<Either<Failure, ResetPasswordModel>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });
}
