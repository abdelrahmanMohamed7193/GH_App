import 'package:aqarat/features/auth/verify_email/data/repos/verify_email_repos.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/verify_email_model.dart';

class VerifyEmailRepoImpl implements VerifyEmailRepo {
  final ApiService? apiService;
  VerifyEmailRepoImpl(this.apiService);

  @override
  Future<Either<Failure, VerifyEmailModel>> verifyEmail({
    required String email,
    required String code,
  }) async {
    try {
      final response = await apiService!.postData(
        endPoint: EndPoints.verifyEmail,
        data: {
          "email": email,
          "code": code,
        },
      );
      final result = VerifyEmailModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }

  @override
  Future<Either<Failure, String>> resendCode({required String email}) async {
    try {
      final response = await apiService!.postData(
        endPoint: EndPoints.resendCode,
        data: {"email": email},
      );
      final message = response.data["message"] ?? "تم إعادة إرسال الرمز";
      return right(message);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
