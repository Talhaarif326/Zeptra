import 'package:frontend/features/auth/data/model/signup_request_model/signup_response_model.dart';
import 'package:frontend/features/auth/domain/entity/signup_entity.dart';

// Flatten the response envelope into the registration result consumed by the bloc.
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
