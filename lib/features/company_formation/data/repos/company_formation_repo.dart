import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../models/company_formation_request_model.dart';

abstract class CompanyFormationRepo {

  Future<Either<Failure, CompanyFormationRequestModel>> createCompanyFormation({
    required String companyName,
    required String phoneNumber,
    required String companyType,
    required bool hasOffice,
    required String notes,
  });
}
