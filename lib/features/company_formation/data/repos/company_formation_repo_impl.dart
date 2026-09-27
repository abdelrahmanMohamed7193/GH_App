import 'dart:convert';

import 'package:aqarat/core/app_services/remote_services/end_points.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/app_services/remote_services/api_service.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failure.dart';
import '../models/company_formation_request_model.dart';
import 'company_formation_repo.dart';

class CompanyFormationRepoImpl implements CompanyFormationRepo {
  final ApiService apiService;

  CompanyFormationRepoImpl(this.apiService);


  @override
  Future<Either<Failure, CompanyFormationRequestModel>> createCompanyFormation({
    required String companyName,
    required String phoneNumber,
    required String companyType,
    required bool hasOffice,
    required String notes,
  }) async {
    try {
      var data = json.encode({
        "companyName": companyName,
        "phoneNumber": phoneNumber,
        "companyType": companyType,
        "hasOffice": hasOffice,
        "notes": notes
      });
      final response = await apiService.postData(
        endPoint: EndPoints.companyFormation,
        data: data,
      );
      final result = CompanyFormationRequestModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
