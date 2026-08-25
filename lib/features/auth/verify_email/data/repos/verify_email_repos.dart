import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../models/verify_email_model.dart';

abstract class VerifyEmailRepo {
  Future<Either<Failure, VerifyEmailModel>> verifyEmail({
    required String email,
    required String code,
  });

  Future<Either<Failure, String>> resendCode({required String email});
}
