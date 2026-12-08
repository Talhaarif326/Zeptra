import 'package:frontend/features/auth/data/model/login_request_model/login_response_model.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';

// Expose authentication results without leaking the nested API response into the UI.
extension ToLoginEntity on LoginResponseModel {
  LoginEntity toEntity() {
    return LoginEntity(
      token: data.token,
      message: message,
      name: data.user.name,
      email: data.user.email,
    );
  }
}
