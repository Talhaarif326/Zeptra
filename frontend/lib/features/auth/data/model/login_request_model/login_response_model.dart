import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

// The API nests the token and user under data; message belongs to the outer envelope.
@freezed
sealed class LoginResponseModel with _$LoginResponseModel {
  factory LoginResponseModel({required Data data, required String message}) =
      _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}

@freezed
sealed class Data with _$Data {
  factory Data({required String token, required User user}) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
sealed class User with _$User {
  factory User({required String name, required String email}) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
