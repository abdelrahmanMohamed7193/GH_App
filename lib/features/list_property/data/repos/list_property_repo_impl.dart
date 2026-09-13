import 'package:dartz/dartz.dart';

import '../../../../core/app_services/remote_services/api_service.dart';
import '../../../../core/app_services/remote_services/end_points.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failure.dart';
import '../models/property_listing_request_model.dart';
import 'list_property_repo.dart';

class ListPropertyRepoImpl implements ListPropertyRepo {
  final ApiService apiService;

  ListPropertyRepoImpl(this.apiService);

  @override
  Future<Either<Failure, void>> submitPropertyListing({
    required PropertyListingRequestModel requestModel,
  }) async {
    try {
      await apiService.postData(
        endPoint: EndPoints.properties,
        data: requestModel.toJson(),
      );
      return right(null);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
