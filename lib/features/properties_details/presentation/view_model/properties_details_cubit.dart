import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../my_bookings/data/models/booking_model.dart' as my_booking;
import '../../../my_bookings/data/repos/my_bookings_repo.dart';
import '../../../my_bookings/presentation/view_model/my_bookings_cubit.dart';
import '../../data/models/booking_model.dart';
import '../../data/models/properties_details_model.dart';
import '../../data/repos/properties_details_repos.dart';
import 'properties_details_states.dart';

class PropertiesDetailCubit extends Cubit<PropertiesDetailsState> {
  PropertiesDetailCubit(
    this.propertiesDetailsRepo,
    this.myBookingsRepo,
    this.myBookingsCubit,
  ) : super(PropertiesDetailsInitial());

  final PropertiesDetailsRepo propertiesDetailsRepo;
  final MyBookingsRepo myBookingsRepo;
  final MyBookingsCubit myBookingsCubit;

  static PropertiesDetailCubit get(BuildContext context) =>
      BlocProvider.of(context);

  PropertiesDetailsModel? propertiesDetailsModel;

  Future<void> getPropertiesDetails({required int propertyId}) async {
    emit(PropertiesDetailsLoading());
    final result = await propertiesDetailsRepo.getPropertiesDetails(
      propertyId: propertyId,
    );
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
    required String contactPhone,
  }) async {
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
        try {
          myBookingsCubit.getMyBookings();
        } catch (_) {}
        emit(BookingPropertySuccessState(message));
      },
    );
  }

  Future<void> cancelBooking({required int propertyId}) async {
    emit(CancelBookingLoading());

    // 1. Try myBookingId from propertiesDetailsModel first
    int? targetBookingId = propertiesDetailsModel?.myBookingId;

    // 2. If null, fetch user bookings to find the active booking for this property
    if (targetBookingId == null) {
      final bookingsResult = await myBookingsRepo.getMyBookings();
      bookingsResult.fold((failure) {}, (bookings) {
        final match = bookings.firstWhere(
          (b) =>
              b.propertyId == propertyId &&
              (b.status?.toLowerCase() != 'cancelled' &&
                  b.status?.toLowerCase() != 'canceled'),
          orElse: () => my_booking.BookingModel(id: null),
        );
        targetBookingId = match.id;
      });
    }

    if (targetBookingId == null) {
      emit(CancelBookingError('Booking ID not found.'));
      return;
    }

    // 3. Call cancel booking API with bookingId
    final result = await propertiesDetailsRepo.cancelBooking(
      bookingId: targetBookingId!,
    );
    result.fold(
      (failure) {
        emit(CancelBookingError(failure.errMessage));
      },
      (message) {
        try {
          myBookingsCubit.getMyBookings();
        } catch (_) {}
        emit(CancelBookingSuccess(message));
      },
    );
  }
}
