import 'package:frontend/core/network/repository_support.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_service.dart';
import 'package:frontend/features/tours/data/tours_mappers.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';
import 'package:frontend/features/tours/domain/tours_entities.dart';

// Coordinate the remote source, error boundary, and model-to-entity conversion.
class TourRepositoryImpl implements TourRepository {
  final TourApiService apiService;

  TourRepositoryImpl(this.apiService);

  @override
  Future<ApiResult<List<TourEntity>>> getTours({String? sort}) async {
    // The callback returns entities, so apiSafeCall wraps ApiResult<List<TourEntity>>.
    return apiSafeCall<List<TourEntity>>(() async {
      final response = await apiService.getTours(sort: sort);
      if (response.data != null) {
        return response.data!.map((tour) => tour.toEntity()).toList();
      }
      throw UnknownApiException(
        statusCode: response.statusCode,
        message: 'The Server Returned No Tours',
      );
    });
  }

  @override
  Future<ApiResult<TourEntity>> createTour({required TourEntity tour}) async {
    final formData = await tour.toFormData();
    return apiSafeCall<TourEntity>(() async {
      final response = await apiService.createTour(tour: formData);
      if (response.data == null) {
        throw UnknownApiException(
          message: 'The Server return No Tour Created',
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity();
    });
  }

  // Reject incomplete checkout credentials before they reach PaymentSheet.
  @override
  Future<ApiResult<PaymentIntentEntity>> createPaymentIntent({
    required String tourId,
  }) {
    return apiSafeCall<PaymentIntentEntity>(() async {
      final response = await apiService.createPaymentIntent(tourId: tourId);
      if (response.data == null ||
          (response.data!.clientSecret?.isEmpty ?? true) ||
          (response.data!.paymentIntentId?.isEmpty ?? true)) {
        throw UnknownApiException(
          message: response.message,
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity(message: response.message);
    });
  }

  // Map confirmation data into the domain and convert API failures consistently.
  @override
  Future<ApiResult<BookingEntity>> confirmBooking({
    required String paymentIntentId,
  }) {
    return apiSafeCall<BookingEntity>(() async {
      final response = await apiService.confirmBooking(
        requestBody: {'paymentIntentId': paymentIntentId},
      );
      if (response.data == null) {
        throw UnknownApiException(
          message: response.message,
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity(message: response.message);
    });
  }

  @override
  Future<ApiResult<List<BookingEntity>>> getMyBookings() {
    return apiSafeCall(() async {
      final response = await apiService.getMyBookings();
      print('response.data: ${response.data}');
      if (response.data != null && response.data!.isNotEmpty) {
        return response.data!
            .map((booking) => booking.toEntity(message: response.message))
            .toList();
      }
      throw UnknownApiException(
        statusCode: response.statusCode,
        message: response.message,
      );
    });
  }
}
