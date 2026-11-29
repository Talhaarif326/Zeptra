import 'package:freezed_annotation/freezed_annotation.dart';

// Generated parts provide immutable models, copyWith, and JSON conversion.
part 'tour_model.freezed.dart';
part 'tour_model.g.dart';

@freezed
// Represent the tour JSON returned inside the backend response data.
abstract class TourModel with _$TourModel {
  const factory TourModel({
    // Map the backend document key to the Dart-facing id property.
    @JsonKey(name: '_id') required String id,
    required String name,
    required int duration,
    required int maxGroupSize,
    required String difficulty,
    required double ratingsAverage,
    required int ratingsQuantity,
    required double price,
    required String summary,
    required String description,
    required String imageCover,
    required List<String> images,
    required List<DateTime> startDates,
    // The backend currently populates each guide as a JSON object.
    required List<Map<String, dynamic>> guides,
    required StartLocation startLocation,
    required List<TourLocation> locations,
  }) = _TourModel;

  factory TourModel.fromJson(Map<String, dynamic> json) =>
      _$TourModelFromJson(json);
}

@freezed
// Starting point and address; GeoJSON coordinates use longitude, then latitude.
abstract class StartLocation with _$StartLocation {
  const factory StartLocation({
    required String description,
    required String type,
    required List<double> coordinates,
    required String address,
  }) = _StartLocation;

  factory StartLocation.fromJson(Map<String, dynamic> json) =>
      _$StartLocationFromJson(json);
}

@freezed
// An itinerary stop with its location and scheduled tour day.
abstract class TourLocation with _$TourLocation {
  const factory TourLocation({
    @JsonKey(name: '_id') required String id,
    required String description,
    required String type,
    required List<double> coordinates,
    required int day,
  }) = _TourLocation;

  factory TourLocation.fromJson(Map<String, dynamic> json) =>
      _$TourLocationFromJson(json);
}
