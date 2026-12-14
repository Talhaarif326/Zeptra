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
    required SignupDataModel data,
  }) = _SignupResponseModel;

  factory SignupResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseModelFromJson(json);
}

@freezed
abstract class SignupDataModel with _$SignupDataModel {
  const factory SignupDataModel({
    required String token,
    required SignupUserModel user,
  }) = _SignupDataModel;

  factory SignupDataModel.fromJson(Map<String, dynamic> json) =>
      _$SignupDataModelFromJson(json);
}

@freezed
abstract class SignupUserModel with _$SignupUserModel {
  const factory SignupUserModel({required String name, required String email}) =
      _SignupUserModel;
  factory SignupUserModel.fromJson(Map<String, dynamic> json) =>
      _$SignupUserModelFromJson(json);
}
