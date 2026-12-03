part of 'create_new_tour_bloc.dart';

@freezed
sealed class CreateNewTourState with _$CreateNewTourState {
  const factory CreateNewTourState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default(null) String? errorMessage,
    @Default(null) String? successMessage,
    @Default('') String name,
    @Default(0) int duration,
    @Default(0) int maxGroupSize,
    @Default('') String difficulty,
    @Default(0.0) double ratingsAverage,
    @Default(0) int ratingsQuantity,
    @Default(0.0) double price,
    @Default('') String summary,
    @Default('') String description,
    @Default('') String imageCover,
    @Default(<String>[]) List<String> images,
    @Default(<DateTime>[]) List<DateTime> startDates,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> guides,
    @Default(
      StartLocationEntity(
        description: '',
        type: 'Point',
        coordinates: <double>[],
        address: '',
      ),
    )
    StartLocationEntity startLocation,
    @Default(<TourLocationEntity>[]) List<TourLocationEntity> locations,
  }) = _CreateNewTourState;
}
