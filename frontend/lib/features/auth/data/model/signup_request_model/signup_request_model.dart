import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_request_model.freezed.dart';
part 'signup_request_model.g.dart';

// confirmPassword must keep this JSON key to match backend signup validation.
@freezed
abstract class SignupRequestModel with _$SignupRequestModel {
  factory SignupRequestModel({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) = _SignupRequestModel;

  factory SignupRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SignupRequestModelFromJson(json);
}
