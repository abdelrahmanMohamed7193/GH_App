
import 'package:aqarat/features/popular_home_details/data/models/booking_model.dart';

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

class BookingPropertyLoading extends PropertiesDetailsState {}

class BookingPropertySuccessState extends PropertiesDetailsState {
  final BookingModel bookingModel;
  BookingPropertySuccessState(this.bookingModel);
}

class BookingPropertyError extends PropertiesDetailsState {
  final String message;
  BookingPropertyError(this.message);
}

class CancelBookingLoading extends PropertiesDetailsState {}

class CancelBookingSuccess extends PropertiesDetailsState {
  final String message;
  CancelBookingSuccess(this.message);
}

class CancelBookingError extends PropertiesDetailsState {
  final String message;
  CancelBookingError(this.message);
}

