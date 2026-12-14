part of 'booking_bloc.dart';

// Each screen owns a separate bloc. Checkout retains the intent ID between requests.
@freezed
sealed class BookingState with _$BookingState {
  const factory BookingState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default('') String tourId,
    @Default('') String message,
    @Default('') String paymentIntentId,
    @Default('') String clientSecret,
    @Default([]) List<BookingEntity> bookings,
  }) = _BookingState;
}
