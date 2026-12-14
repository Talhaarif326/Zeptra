import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_password_model.freezed.dart';
part 'update_password_model.g.dart';

@freezed
sealed class UpdatePasswordModel with _$UpdatePasswordModel {
  const factory UpdatePasswordModel({
    required String token,
    required UpdatePasswordUserModel user,
  }) = _UpdatePasswordModel;

  factory UpdatePasswordModel.fromJson(Map<String, dynamic> json) =>
      _$UpdatePasswordModelFromJson(json);
}

@freezed
sealed class UpdatePasswordUserModel with _$UpdatePasswordUserModel {
  const factory UpdatePasswordUserModel({
    required String name,
    required String email,
  }) = _UpdatePasswordUserModel;

  factory UpdatePasswordUserModel.fromJson(Map<String, dynamic> json) =>
      _$UpdatePasswordUserModelFromJson(json);
}
