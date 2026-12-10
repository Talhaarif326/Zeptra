part of 'booking_bloc.dart';

// Both requests currently share status/message; intent details survive confirmation.
@freezed
sealed class BookingBlocState with _$BookingBlocState {
  const factory BookingBlocState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default('') String tourId,
    @Default('') String message,
    @Default('') String paymentIntentId,
    @Default('') String clientSecret,
  }) = _BookingBlocState;
}
