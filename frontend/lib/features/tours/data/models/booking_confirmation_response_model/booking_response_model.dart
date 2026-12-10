import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_response_model.freezed.dart';
part 'booking_response_model.g.dart';

// JSON payload returned when the backend confirms and creates a booking.
@freezed
sealed class BookingResponseModel with _$BookingResponseModel {
  const factory BookingResponseModel({
    required String userId,
    required String tourId,
    required DateTime createdAt,
  }) = _BookingResponseModel;

  factory BookingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BookingResponseModelFromJson(json);
}
