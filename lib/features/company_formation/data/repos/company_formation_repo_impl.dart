import 'package:dartz/dartz.dart';

import '../../../../core/app_services/remote_services/api_service.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failure.dart';
import 'company_formation_repo.dart';

class CompanyFormationRepoImpl implements CompanyFormationRepo {
  final ApiService apiService;

  CompanyFormationRepoImpl(this.apiService);
}
