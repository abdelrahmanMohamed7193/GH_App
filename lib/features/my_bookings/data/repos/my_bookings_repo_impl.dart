import 'package:dartz/dartz.dart';

import '../../../../core/app_services/remote_services/api_service.dart';
import '../../../../core/app_services/remote_services/end_points.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failure.dart';
import '../models/booking_model.dart';
import 'my_bookings_repo.dart';

class MyBookingsRepoImpl implements MyBookingsRepo {
  final ApiService apiService;

  MyBookingsRepoImpl(this.apiService);

  @override
  Future<Either<Failure, List<BookingModel>>> getMyBookings() async {
    try {
      final response = await apiService.getData(endPoint: EndPoints.myBookings);

      final List<dynamic> data = response.data;
      final result = data.map((e) => BookingModel.fromJson(e)).toList();

      return right(result);
    } catch (e) {
      return left(handleError(e));
    }
  }
}
