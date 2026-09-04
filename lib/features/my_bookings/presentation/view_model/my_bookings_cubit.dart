import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/booking_model.dart';
import '../../data/repos/my_bookings_repo.dart';
import 'my_bookings_states.dart';

class MyBookingsCubit extends Cubit<MyBookingsState> {
  final MyBookingsRepo myBookingsRepo;

  MyBookingsCubit(this.myBookingsRepo) : super(MyBookingsInitial());

  // Bookings

  /// جميع الحجوزات
  List<BookingModel> bookings = [];

  bool isLoading = false;

  // Get Bookings

  Future<void> getMyBookings() async {
    if (isLoading) return;

    isLoading = true;
    emit(MyBookingsLoading());

    final result = await myBookingsRepo.getMyBookings();

    result.fold(
      // Failure
      (failure) {
        isLoading = false;
        emit(MyBookingsFailure(message: failure.errMessage));
      },

      // Success
      (data) {
        isLoading = false;
        bookings = data;

        emit(MyBookingsSuccess(bookings: List<BookingModel>.from(bookings)));
      },
    );
  }

  // Refresh

  Future<void> refreshBookings() async {
    await getMyBookings();
  }

  // Helper for Status Filtering (Confirmed / Pending / etc.)

  List<BookingModel> getBookingsByStatus(String status) {
    if (status.isEmpty || status == 'All') {
      return bookings;
    }
    return bookings
        .where(
          (item) => (item.status ?? '').toLowerCase() == status.toLowerCase(),
        )
        .toList();
  }
}
