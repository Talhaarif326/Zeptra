import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

// The API nests the token and user under data; message belongs to the outer envelope.
@freezed
sealed class LoginResponseModel with _$LoginResponseModel {
  factory LoginResponseModel({
    required LoginDataModel data,
    required String message,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}

@freezed
sealed class LoginDataModel with _$LoginDataModel {
  factory LoginDataModel({
    required String token,
    required LoginUserModel user,
  }) = _LoginDataModel;

  factory LoginDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoginDataModelFromJson(json);
}

@freezed
sealed class LoginUserModel with _$LoginUserModel {
  factory LoginUserModel({required String name, required String email}) =
      _LoginUserModel;

  factory LoginUserModel.fromJson(Map<String, dynamic> json) =>
      _$LoginUserModelFromJson(json);
}
