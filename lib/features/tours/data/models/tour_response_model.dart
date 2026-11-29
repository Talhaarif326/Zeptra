import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/features/tours/data/models/tour_model.dart';

part 'tour_response_model.freezed.dart';
part 'tour_response_model.g.dart';

// Match the backend's common status, statusCode, message, and data envelope.
@freezed
abstract class TourResponseModel with _$TourResponseModel {
  const factory TourResponseModel({
    required List<TourModel> data,
    required String status,
    required int statusCode,
    required String message,
  }) = _TourResponseModel;

  factory TourResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TourResponseModelFromJson(json);
}
