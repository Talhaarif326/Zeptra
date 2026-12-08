import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_response_model.freezed.dart';
part 'reset_password_response_model.g.dart';

@freezed
sealed class ResetPasswordResponseModel with _$ResetPasswordResponseModel {
  const factory ResetPasswordResponseModel({
    required String token,
    required User user,
  }) = _ResetPasswordResponseModel;

  factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseModelFromJson(json);
}

@freezed
sealed class User with _$User {
  factory User({required String name, required String email}) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
