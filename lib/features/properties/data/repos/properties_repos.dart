import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../models/properties_model.dart';

abstract class PropertiesRepo {
  Future<Either<Failure, PropertiesModel>> getAllProperties({
    required int pageNumber,
    required int pageSize,
    String? name,
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    double? minArea,
    double? maxArea,
  });

  Future<Either<Failure, List<String>>> getCities();
  Future<Either<Failure, List<String>>> getManagedCities();
}
