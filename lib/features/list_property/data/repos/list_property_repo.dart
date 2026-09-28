import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/errors/failure.dart';
import '../models/property_listing_request_model.dart';

abstract class ListPropertyRepo {
  Future<Either<Failure, void>> submitPropertyListing({
    required PropertyListingRequestModel requestModel,
    required List<XFile> images,
  });
}
