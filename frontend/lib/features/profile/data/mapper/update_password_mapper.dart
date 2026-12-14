import 'package:frontend/features/profile/data/models/update_password_model.dart';
import 'package:frontend/features/profile/domain/entity/update_password_entity.dart';

// The repository handles the new token. The UI only needs the account details and message.
extension UpdatePasswordMapper on UpdatePasswordModel {
  UpdatePasswordEntity toEntity({required String message}) {
    return UpdatePasswordEntity(
      message: message,
      name: user.name,
      email: user.email,
    );
  }
}
