import '../../data/models/properties_model.dart';

abstract class PropertiesState {}

class PropertiesInitial extends PropertiesState {}

class PropertiesLoading extends PropertiesState {}

class PropertiesSuccess extends PropertiesState {
  final PropertiesModel properties;
  final bool hasMore;

  PropertiesSuccess({
    required this.properties,
    required this.hasMore,
  });
}

class PropertiesPaginationLoading extends PropertiesState {
  final PropertiesModel properties;

  PropertiesPaginationLoading({
    required this.properties,
  });
}

class PropertiesFailure extends PropertiesState {
  final String message;

  PropertiesFailure({
    required this.message,
  });
}

class PropertiesPaginationFailure extends PropertiesState {
  final PropertiesModel properties;
  final String message;

  PropertiesPaginationFailure({
    required this.properties,
    required this.message,
  });
}