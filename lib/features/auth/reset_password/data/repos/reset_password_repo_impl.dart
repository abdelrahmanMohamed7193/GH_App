import 'package:aqarat/core/app_services/remote_services/api_service.dart';
import 'package:aqarat/core/app_services/remote_services/end_points.dart';
import 'package:aqarat/core/errors/error_handler.dart';
import 'package:aqarat/core/errors/failure.dart';
import 'package:aqarat/features/auth/reset_password/data/models/reset_password_model.dart';
import 'package:aqarat/features/auth/reset_password/data/repos/reset_password_repo.dart';
import 'package:dartz/dartz.dart';

class ResetPasswordRepoImpl implements ResetPasswordRepo {
  final ApiService? apiService;
  ResetPasswordRepoImpl(this.apiService);

  @override
  Future<Either<Failure, ResetPasswordModel>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    try {
      final response = await apiService!.postData(
        endPoint: EndPoints.resetPassword,
        data: {
          "email": email.trim(),
          "code": code.trim(),
          "newPassword": newPassword,
        },
      );
      final result = ResetPasswordModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
