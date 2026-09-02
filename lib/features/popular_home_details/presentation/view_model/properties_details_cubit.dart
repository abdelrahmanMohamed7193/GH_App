import 'package:aqarat/features/popular_home_details/presentation/view_model/properties_details_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/properties_details_model.dart';
import '../../data/repos/properties_details_repos.dart';


class PropertiesDetailCubit extends Cubit<PropertiesDetailsState> {
  PropertiesDetailCubit(this.propertiesDetailsRepo) : super(PropertiesDetailsInitial());

  final PropertiesDetailsRepo propertiesDetailsRepo;

  static PropertiesDetailCubit get(BuildContext context) => BlocProvider.of(context);


  PropertiesDetailsModel? propertiesDetailsModel;
  Future<void> getPropertiesDetails({required int propertyId}) async {
    emit(PropertiesDetailsLoading());
    final result = await propertiesDetailsRepo.getPropertiesDetails(propertyId: propertyId);
    result.fold(
          (failure) {
        emit(PropertiesDetailsError(failure.errMessage));
      },
          (message) {
            propertiesDetailsModel = message;
        emit(PropertiesDetailsSuccessState(message));
      },
    );
  }
}