import 'package:dartz/dartz.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/add_remove_to_fav_model.dart';
import '../models/fav_model.dart';
import 'fav_repos.dart';

class FavRepoImpl implements FavRepo {
  final ApiService? apiService;
  FavRepoImpl(this.apiService);

  @override
  Future<Either<Failure, List<FavModel>>> getAllFavProperties() async {
    try {
      final response = await apiService!.getData(
        endPoint: EndPoints.favorites,
      );

      final dynamic data = response.data;

      // The API returns a paginated object with "items" (like properties)
      final List<FavModel> favorites = [];

      if (data is Map<String, dynamic> && data["items"] is List) {
        for (final item in data["items"] as List) {
          favorites.add(FavModel.fromJson(item as Map<String, dynamic>));
        }
      } else if (data is List) {
        for (final item in data) {
          favorites.add(FavModel.fromJson(item as Map<String, dynamic>));
        }
      }

      return right(favorites);
    } catch (e) {
      return left(handleError(e));
    }
  }

  @override
  Future<Either<Failure, AddAndRemoveToFavModel>> addFavorite(int propertyId) async {
    try {
      final response = await apiService!.postData(
        endPoint: EndPoints.favorites,
        data: {'propertyId': propertyId},
      );
      final result = AddAndRemoveToFavModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }

  @override
  Future<Either<Failure, AddAndRemoveToFavModel>> removeFavorite(int propertyId) async {
    try {
      final response = await apiService!.deleteData(
        endPoint: '${EndPoints.favorites}/$propertyId',
      );
      final result = AddAndRemoveToFavModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
