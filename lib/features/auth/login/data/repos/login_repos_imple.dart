import 'package:aqarat/features/auth/login/data/repos/login_repos.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/login_model.dart';

class LoginRepoImpl implements LoginRepo {
  final ApiService? apiService;
  LoginRepoImpl(this.apiService);

  @override
  Future<Either<Failure, LoginModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiService!.postData(
        endPoint: EndPoints.login,
        data: {
          "email": email,
          "password": password,
        },
      );
      final result = LoginModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
