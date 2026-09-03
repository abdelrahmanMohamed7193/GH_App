import 'package:aqarat/features/popular_home_details/data/models/booking_model.dart';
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


  BookingModel? bookingModel;
  Future<void> bookingProperty({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String notes,
    required String contactPhone,}) async {
    emit(BookingPropertyLoading());
    final result = await propertiesDetailsRepo.bookingProperty(
        propertyId: propertyId,
        checkInDate: checkInDate,
        checkOutDate: checkOutDate,
        notes: notes,
        contactPhone: contactPhone,
    );
    result.fold(
          (failure) {
        emit(BookingPropertyError(failure.errMessage));
      },
          (message) {
            bookingModel = message;
        emit(BookingPropertySuccessState(message));
      },
    );
  }

  Future<void> cancelBooking({required int propertyId}) async {
    emit(CancelBookingLoading());
    final result = await propertiesDetailsRepo.cancelBooking(
      propertyId: propertyId,
    );
    result.fold(
      (failure) {
        emit(CancelBookingError(failure.errMessage));
      },
      (message) {
        emit(CancelBookingSuccess(message));
      },
    );
  }

}