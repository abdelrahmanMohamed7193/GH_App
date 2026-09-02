import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../models/properties_details_model.dart';

abstract class PropertiesDetailsRepo {
  Future<Either<Failure, PropertiesDetailsModel>> getPropertiesDetails({
    required int propertyId,
  });
}