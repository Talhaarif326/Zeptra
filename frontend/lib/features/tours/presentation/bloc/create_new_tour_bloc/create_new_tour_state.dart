part of 'create_new_tour_bloc.dart';

// Stores the current sheet inputs and submission status independently of widgets.
@freezed
sealed class CreateNewTourState with _$CreateNewTourState {
  const factory CreateNewTourState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default(null) String? errorMessage,
    @Default(null) String? successMessage,
    @Default('') String name,
    @Default(0) int duration,

    @Default('') String difficulty,

    @Default(0.0) double price,
    @Default('') String summary,

    @Default('') String imageCover,
    @Default(0.0) double latitude,
    @Default(0.0) double longitude,
    @Default('') String startLocationDescription,
    // A stop is included only when both optional coordinates have been supplied.
    double? locationLatitude,
    double? locationLongitude,
    @Default('') String locationDescription,
    int? locationDay,
    int? maxGroupSize,
    // The form currently accepts one image while the API expects a list.
    @Default(<String>[]) List<String> images,
  }) = _CreateNewTourState;
}
