import '../../data/models/booking_model.dart';

abstract class MyBookingsState {}

class MyBookingsInitial extends MyBookingsState {}

class MyBookingsLoading extends MyBookingsState {}

class MyBookingsSuccess extends MyBookingsState {
  final List<BookingModel> bookings;

  MyBookingsSuccess({required this.bookings});
}

class MyBookingsFailure extends MyBookingsState {
  final String message;

  MyBookingsFailure({required this.message});
}
