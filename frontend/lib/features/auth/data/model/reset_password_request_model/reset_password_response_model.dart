import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_response_model.freezed.dart';
part 'reset_password_response_model.g.dart';

@freezed
sealed class ResetPasswordResponseModel with _$ResetPasswordResponseModel {
  const factory ResetPasswordResponseModel({
    required String token,
    required ResetPasswordUserModel user,
  }) = _ResetPasswordResponseModel;

  factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseModelFromJson(json);
}

@freezed
sealed class ResetPasswordUserModel with _$ResetPasswordUserModel {
  factory ResetPasswordUserModel({
    required String name,
    required String email,
  }) = _ResetPasswordUserModel;

  factory ResetPasswordUserModel.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordUserModelFromJson(json);
}
