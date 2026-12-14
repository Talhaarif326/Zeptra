import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/features/tours/data/models/tour_model/tour_model.dart';

part 'booking_list_item_model.freezed.dart';
part 'booking_list_item_model.g.dart';

@freezed
sealed class BookingListItemModel with _$BookingListItemModel {
  const factory BookingListItemModel({
    // The list endpoint populates tourId with a tour object. Confirmation returns an ID.
    @JsonKey(name: 'tourId') required BookedTourModel tour,
    required String userId,
    required DateTime createdAt,
  }) = _BookingListItemModel;

  factory BookingListItemModel.fromJson(Map<String, dynamic> json) =>
      _$BookingListItemModelFromJson(json);
}

@freezed
sealed class BookedTourModel with _$BookedTourModel {
  const factory BookedTourModel({
    @JsonKey(name: '_id') required String id,
    required String name,
    required StartLocationModel startLocation,
    required String imageCover,
  }) = _BookedTourModel;

  factory BookedTourModel.fromJson(Map<String, dynamic> json) =>
      _$BookedTourModelFromJson(json);
}
