import 'package:frontend/features/auth/data/model/login_response_model.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';

extension ToLoginEntity on LoginResponseModel {
  LoginEntity toEntity() {
    return LoginEntity(token: data.token, message: message);
  }
}
