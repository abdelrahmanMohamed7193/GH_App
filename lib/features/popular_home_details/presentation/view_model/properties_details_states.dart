
import '../../data/models/properties_details_model.dart';

abstract class PropertiesDetailsState {}

class PropertiesDetailsInitial extends PropertiesDetailsState {}

class PropertiesDetailsLoading extends PropertiesDetailsState {}

class PropertiesDetailsSuccessState extends PropertiesDetailsState {
  final PropertiesDetailsModel propertiesDetailsModel;
  PropertiesDetailsSuccessState(this.propertiesDetailsModel);
}

class PropertiesDetailsError extends PropertiesDetailsState {
  final String message;
  PropertiesDetailsError(this.message);
}

