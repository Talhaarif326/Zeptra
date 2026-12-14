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
    // Optional backend fields remain null when absent from a response.
    int? duration,
    int? maxGroupSize,
    required String difficulty,
    double? ratingsAverage,
    int? ratingsQuantity,
    required double price,
    required String summary,
    String? description,
    required String imageCover,
    List<String>? images,
    List<DateTime>? startDates,
    // The backend currently populates each guide as a JSON object.
    List<Map<String, dynamic>>? guides,
    StartLocationModel? startLocation,
    List<TourLocation>? locations,
  }) = _TourModel;

  factory TourModel.fromJson(Map<String, dynamic> json) =>
      _$TourModelFromJson(json);
}

@freezed
// Starting point and address; GeoJSON coordinates use longitude, then latitude.
abstract class StartLocationModel with _$StartLocationModel {
  const factory StartLocationModel({
    String? description,
    String? type,
    List<double>? coordinates,
    String? address,
  }) = _StartLocationModel;

  factory StartLocationModel.fromJson(Map<String, dynamic> json) =>
      _$StartLocationModelFromJson(json);
}

@freezed
// An itinerary stop with its location and scheduled tour day.
abstract class TourLocation with _$TourLocation {
  const factory TourLocation({
    @JsonKey(name: '_id') required String id,
    String? description,
    String? type,
    List<double>? coordinates,
    int? day,
  }) = _TourLocation;

  factory TourLocation.fromJson(Map<String, dynamic> json) =>
      _$TourLocationFromJson(json);
}
