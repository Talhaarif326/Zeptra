import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.g.dart';
part 'profile_model.freezed.dart';

@freezed
sealed class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    String? name,
    String? email,
    String? role,
    String? message,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}
