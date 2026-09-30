import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../models/booking_model.dart';
import '../models/properties_details_model.dart';

abstract class PropertiesDetailsRepo {
  Future<Either<Failure, PropertiesDetailsModel>> getPropertiesDetails({
    required int propertyId,
  });
  Future<Either<Failure, BookingModel>> bookingProperty({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String notes,
    required String contactPhone,
  });

  Future<Either<Failure, String>> cancelBooking({
    required int bookingId,
  });
}
