import 'package:frontend/features/profile/data/models/profile_model.dart';
import 'package:frontend/features/profile/domain/entity/profile_entity.dart';

extension ProfileMapper on ProfileModel {
  ProfileEntity toEntity({required String message}) {
    return ProfileEntity(
      name: name ?? "",
      email: email ?? "",
      role: role ?? "",
      message: message,
    );
  }
}
