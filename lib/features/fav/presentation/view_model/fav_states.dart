import '../../data/models/fav_model.dart';

abstract class FavState {}

class FavInitial extends FavState {}

class FavLoading extends FavState {}

class FavSuccess extends FavState {
  final List<FavModel> favorites;
  FavSuccess(this.favorites);
}

class FavError extends FavState {
  final String message;
  FavError(this.message);
}

class FavToggleLoading extends FavState {
  final int propertyId;
  FavToggleLoading(this.propertyId);
}

class FavToggleError extends FavState {
  final String message;
  final int propertyId;
  FavToggleError(this.propertyId, this.message);
}

class FavToggleSuccess extends FavState {
  final int propertyId;
  final bool isFavorite;
  FavToggleSuccess(this.propertyId, this.isFavorite);
}

