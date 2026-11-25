import 'package:freezed_annotation/freezed_annotation.dart';

part 'tour_model.freezed.dart';
part 'tour_model.g.dart';

@freezed
abstract class TourModel with _$TourModel {
  const factory TourModel({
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
    required List<String> guides,
    required StartLocation startLocation,
    required List<TourLocation> locations,
  }) = _TourModel;

  factory TourModel.fromJson(Map<String, dynamic> json) =>
      _$TourModelFromJson(json);
}

@freezed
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
