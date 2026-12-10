import 'package:frontend/features/tours/data/models/booking_confirmation_response_model/booking_response_model.dart';
import 'package:frontend/features/tours/domain/entities/booking_entity.dart';

// Combine booking response data with the message from the API envelope.
extension BookingMapper on BookingResponseModel {
  BookingEntity toEntity({required String message}) {
    return BookingEntity(
      userId: userId,
      tourId: tourId,
      message: message,
      createdAt: createdAt,
    );
  }
}
