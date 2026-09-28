import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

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
    required List<XFile> images,
  }) async {
    try {
      Response response;
      try {
        response = await apiService.postData(
          endPoint: EndPoints.properties,
          data: requestModel.toJson(),
        );
      } catch (e) {
        final errStr = e.toString().toLowerCase();
        if (errStr.contains('403') || errStr.contains('forbidden')) {
          response = await apiService.postData(
            endPoint: EndPoints.propertiesAdmin,
            data: requestModel.toJson(),
          );
        } else {
          rethrow;
        }
      }

      final responseData = response.data;
      final int propertyId = (responseData is Map)
          ? (responseData['id'] ?? responseData['data']?['id'] ?? 0)
          : 0;

      if (images.isNotEmpty && propertyId > 0) {
        final List<MultipartFile> multipartFiles = [];
        for (final image in images) {
          multipartFiles.add(
            await MultipartFile.fromFile(
              image.path,
              filename: image.path.split('/').last,
            ),
          );
        }

        final formData = FormData.fromMap({'files': multipartFiles});

        await apiService.postData(
          endPoint: EndPoints.propertyImages(propertyId),
          data: formData,
          isMultipart: true,
        );
      }

      return right(null);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
