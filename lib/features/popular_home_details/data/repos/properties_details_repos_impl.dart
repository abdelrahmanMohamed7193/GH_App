import 'package:aqarat/features/popular_home_details/data/repos/properties_details_repos.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/properties_details_model.dart';

class PropertiesDetailsRepoImpl implements PropertiesDetailsRepo {
  final ApiService? apiService;
  PropertiesDetailsRepoImpl(this.apiService);

  @override
  Future<Either<Failure, PropertiesDetailsModel>> getPropertiesDetails({
    required int propertyId,
  }) async {
    try {

      final response = await apiService!.getData(
        endPoint: "${EndPoints.properties}/$propertyId",
      );
      final result = PropertiesDetailsModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
