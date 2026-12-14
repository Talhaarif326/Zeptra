import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_confirmation_model.freezed.dart';
part 'booking_confirmation_model.g.dart';

// JSON payload returned when the backend confirms and creates a booking.
@freezed
sealed class BookingConfirmationModel with _$BookingConfirmationModel {
  const factory BookingConfirmationModel({
    required String userId,
    required String tourId,
    required DateTime createdAt,
  }) = _BookingConfirmationModel;

  factory BookingConfirmationModel.fromJson(Map<String, dynamic> json) =>
      _$BookingConfirmationModelFromJson(json);
}
