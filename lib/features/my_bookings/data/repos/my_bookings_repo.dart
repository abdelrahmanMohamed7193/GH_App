import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../models/booking_model.dart';

abstract class MyBookingsRepo {
  Future<Either<Failure, List<BookingModel>>> getMyBookings();
}
