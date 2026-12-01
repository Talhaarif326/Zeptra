import 'package:frontend/features/auth/data/model/signup_response_model.dart';
import 'package:frontend/features/auth/domain/entity/signup_entity.dart';

extension SignupResponseToEntityConverter on SignupResponseModel {
  SignupEntity toEntity() {
    return SignupEntity(
      name: data.user.name,
      email: data.user.email,
      token: data.token,
      message: message,
    );
  }
}
