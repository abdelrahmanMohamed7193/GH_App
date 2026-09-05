import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/fav_model.dart';
import '../../data/repos/fav_repos.dart';
import 'fav_states.dart';

class FavCubit extends Cubit<FavState> {
  FavCubit(this.favRepo) : super(FavInitial());

  final FavRepo favRepo;

  static FavCubit get(BuildContext context) => BlocProvider.of(context);

  List<FavModel> favorites = [];

  bool isLoading = false;

  Future<void> getAllFavProperties() async {
    if (isLoading) return;
    if (isClosed) return;

    isLoading = true;
    emit(FavLoading());

    final result = await favRepo.getAllFavProperties();

    result.fold(
      (failure) {
        isLoading = false;
        if (isClosed) return;
        emit(FavError(failure.errMessage));
      },
      (data) {
        isLoading = false;
        favorites = data;
        if (isClosed) return;
        emit(FavSuccess(List<FavModel>.from(favorites)));
      },
    );
  }

  Future<void> refreshFavorites() async {
    await getAllFavProperties();
  }

  bool isFavorite(int propertyId) {
    return favorites.any((fav) => fav.id == propertyId);
  }

  Future<void> toggleFavorite(FavModel fav) async {
    final int? propertyId = fav.id;
    if (propertyId == null) return;

    final bool wasFavorite = isFavorite(propertyId);

    // Optimistic update
    if (wasFavorite) {
      favorites.removeWhere((item) => item.id == propertyId);
    } else {
      favorites.insert(0, fav);
    }
    emit(FavSuccess(List<FavModel>.from(favorites)));
    emit(FavToggleLoading(propertyId));

    final result = wasFavorite
        ? await favRepo.removeFavorite(propertyId)
        : await favRepo.addFavorite(propertyId);

    result.fold(
      (failure) {
        // Rollback on failure
        if (wasFavorite) {
          favorites.insert(0, fav);
        } else {
          favorites.removeWhere((item) => item.id == propertyId);
        }
        if (isClosed) return;
        emit(FavSuccess(List<FavModel>.from(favorites)));
        emit(FavToggleError(propertyId, failure.errMessage));
      },
      (_) {
        if (isClosed) return;
        emit(FavSuccess(List<FavModel>.from(favorites)));
        emit(FavToggleSuccess(propertyId, !wasFavorite));
      },
    );
  }
}
