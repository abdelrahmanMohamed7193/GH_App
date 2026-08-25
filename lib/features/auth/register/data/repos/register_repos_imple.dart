import 'package:aqarat/features/auth/register/data/repos/register_repos.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/register_model.dart';



class RegisterRepoImpl implements RegisterRepo {
  final ApiService? apiService;
  RegisterRepoImpl(this.apiService);

  @override
  Future<Either<Failure, RegisterModel>> register({required FormData data}) async {
    try {
      final response = await apiService!.postData(
        endPoint: EndPoints.register,
        data: data,
        isMultipart: true,
      );
      final result = RegisterModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }










}