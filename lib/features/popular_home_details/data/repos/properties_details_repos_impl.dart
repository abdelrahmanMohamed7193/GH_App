import 'package:aqarat/features/popular_home_details/data/repos/properties_details_repos.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/app_services/remote_services/api_service.dart';
import '../../../../../core/app_services/remote_services/end_points.dart';
import '../../../../../core/errors/error_handler.dart';
import '../../../../../core/errors/failure.dart';
import '../models/booking_model.dart';
import '../models/properties_details_model.dart';

class PropertiesDetailsRepoImpl implements PropertiesDetailsRepo {
  final ApiService? apiService;
  PropertiesDetailsRepoImpl(this.apiService);

  @override
  Future<Either<Failure, PropertiesDetailsModel>> getPropertiesDetails({
    required int propertyId,
  }) async {
    try {

      final response = await apiService!.getData(
        endPoint: "${EndPoints.properties}/$propertyId",
      );
      final result = PropertiesDetailsModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }



  @override
  Future<Either<Failure, BookingModel>> bookingProperty({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String notes,
    required String contactPhone,
  }) async {
    try {

      final response = await apiService!.postData(
        endPoint: EndPoints.bookings,
        data: {
          'propertyId': propertyId,
          'checkInDate': checkInDate,
          'checkOutDate': checkOutDate,
          'notes': notes,
          'contactPhone': contactPhone,
        },
      );
      final result = BookingModel.fromJson(response.data);
      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }

  @override
  Future<Either<Failure, String>> cancelBooking({
    required int propertyId,
  }) async {
    try {
      await apiService!.deleteData(
        endPoint: EndPoints.cancelBooking,
        data: {'propertyId': propertyId},
      );
      return right('Booking cancelled successfully');
    } catch (e) {
      return left(handleError(e));
    }
  }

}
