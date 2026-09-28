import 'package:aqarat/features/properties/data/repos/properties_repos.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/properties_model.dart';

class PropertiesRepoImpl implements PropertiesRepo {
  final ApiService apiService;

  PropertiesRepoImpl(this.apiService);

  @override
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
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'pageNumber': pageNumber,
        'pageSize': pageSize,
      };

      if (name != null && name.isNotEmpty) {
        queryParams['name'] = name;
      }

      if (category != null && category.isNotEmpty) {
        queryParams['category'] = category;
      }

      if (city != null && city.isNotEmpty) {
        queryParams['city'] = city;
      }

      if (minPrice != null) {
        queryParams['minPrice'] = minPrice;
      }

      if (maxPrice != null) {
        queryParams['maxPrice'] = maxPrice;
      }

      if (minArea != null) {
        queryParams['minArea'] = minArea;
      }

      if (maxArea != null) {
        queryParams['maxArea'] = maxArea;
      }

      final response = await apiService.getData(
        endPoint: 'properties',
        query: queryParams,
      );

      final result = PropertiesModel.fromJson(
        response.data,
      );

      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getCities() async {
    try {
      final response = await apiService.getData(
        endPoint: EndPoints.propertiesCities,
      );

      final dynamic data = response.data;
      final List<String> cities = [];

      if (data is List) {
        cities.addAll(data.map((item) => item.toString()));
      } else if (data is Map<String, dynamic>) {
        final items = data['data'] ?? data['cities'] ?? data['items'];
        if (items is List) {
          cities.addAll(items.map((item) => item.toString()));
        }
      }

      return right(cities);
    } catch (e) {
      return left(handleError(e));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getManagedCities() async {
    try {
      final response = await apiService.getData(
        endPoint: EndPoints.cities,
      );

      final dynamic data = response.data;
      final List<String> cities = [];

      if (data is List) {
        for (final item in data) {
          if (item is Map) {
            final name = item['name'] ?? item['title'] ?? item['cityName'];
            if (name != null) cities.add(name.toString());
          } else if (item != null) {
            cities.add(item.toString());
          }
        }
      } else if (data is Map<String, dynamic>) {
        final items = data['data'] ?? data['cities'] ?? data['items'];
        if (items is List) {
          for (final item in items) {
            if (item is Map) {
              final name = item['name'] ?? item['title'] ?? item['cityName'];
              if (name != null) cities.add(name.toString());
            } else if (item != null) {
              cities.add(item.toString());
            }
          }
        }
      }

      return right(cities);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
