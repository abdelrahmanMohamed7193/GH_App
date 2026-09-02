import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../models/forget_password_model.dart';

abstract class ForgetPasswordRepo {
  Future<Either<Failure, ForgetPasswordModel>> sendPasswordResetEmail({
    required String email,

  });
}