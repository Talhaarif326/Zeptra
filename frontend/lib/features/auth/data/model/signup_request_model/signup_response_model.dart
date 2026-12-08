import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_response_model.freezed.dart';
part 'signup_response_model.g.dart';

// Match the signup envelope, including its nested token and public user details.
@freezed
abstract class SignupResponseModel with _$SignupResponseModel {
  factory SignupResponseModel({
    required String status,
    required int statusCode,
    required String message,
    required Data data,
  }) = _SignupResponseModel;

  factory SignupResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseModelFromJson(json);
}

@freezed
abstract class Data with _$Data {
  const factory Data({required String token, required User user}) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
abstract class User with _$User {
  const factory User({required String name, required String email}) = _User;
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
