import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../models/add_remove_to_fav_model.dart';
import '../models/fav_model.dart';

abstract class FavRepo {

  Future<Either<Failure, List<FavModel>>> getAllFavProperties();

  Future<Either<Failure, AddAndRemoveToFavModel>> addFavorite(int propertyId);

  Future<Either<Failure, AddAndRemoveToFavModel>> removeFavorite(int propertyId);

}
