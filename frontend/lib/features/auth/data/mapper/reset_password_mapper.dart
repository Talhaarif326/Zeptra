import 'package:frontend/features/auth/data/model/reset_password_request_model/reset_password_response_model.dart';
import 'package:frontend/features/auth/domain/entity/reset_password_entity.dart';

extension ResetPasswordResponseModelMapper on ResetPasswordResponseModel {
  ResetPasswordEntity toEntity({required String message}) {
    return ResetPasswordEntity(
      token: token,
      name: user.name,
      email: user.email,
      message: message,
    );
  }
}
