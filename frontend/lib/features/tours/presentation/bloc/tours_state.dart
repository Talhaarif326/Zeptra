part of 'tours_bloc.dart';

// Keep the tour list together with its loading and failure presentation state.
@freezed
sealed class ToursState with _$ToursState {
  const factory ToursState({
    @Default([]) List<TourEntity> tours,
    @Default(ApiStatus.loading) ApiStatus status,
    @Default(null) String? error,
  }) = _ToursState;
}
