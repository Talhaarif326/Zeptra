import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request_model.freezed.dart';
part 'login_request_model.g.dart';

// Serialized as the login body; response-only user and token fields are excluded.
@freezed
sealed class LoginRequestModel with _$LoginRequestModel {
  factory LoginRequestModel({required String email, required String password}) =
      _LoginRequestModel;

  factory LoginRequestModel.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestModelFromJson(json);
}
