import 'dart:convert';
import 'package:dartz/dartz.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/forget_password_model.dart';
import 'forget_password_repo.dart';

class ForgetPasswordRepoImpl implements ForgetPasswordRepo {
  final ApiService? apiService;
  ForgetPasswordRepoImpl(this.apiService);

  @override
  Future<Either<Failure, ForgetPasswordModel>> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      var data = json.encode({
        "email": "ahmed.test@example.com"
      });
      final response = await apiService!.postData(
        endPoint: EndPoints.forgotPassword,
        data: data,
      );
      final result = ForgetPasswordModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
