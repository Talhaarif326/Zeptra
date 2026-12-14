import 'package:frontend/features/tours/data/models/booking_confirmation_model/booking_confirmation_model.dart';
import 'package:frontend/features/tours/data/models/booking_list_item_model/booking_list_item_model.dart';
import 'package:frontend/features/tours/domain/entities/booking_entity.dart';

// Combine booking response data with the message from the API envelope.
extension BookingConfirmationMapper on BookingConfirmationModel {
  BookingEntity toEntity({required String message}) {
    return BookingEntity(
      userId: userId,
      tourId: tourId,
      tourName: null,
      tourImageCover: null,
      address: null,
      message: message,
      createdAt: createdAt,
    );
  }
}

// Use the booking timestamp for the card, even when the nested tour has its own createdAt.
extension BookingListItemMapper on BookingListItemModel {
  BookingEntity toEntity({required String message}) {
    return BookingEntity(
      userId: userId,
      tourId: tour.id,
      tourName: tour.name,
      tourImageCover: tour.imageCover,
      address: tour.startLocation.address,
      message: message,
      createdAt: createdAt,
    );
  }
}
