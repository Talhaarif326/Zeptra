import 'package:frontend/features/splash/data/models/get_me_model.dart';
import 'package:frontend/features/splash/domain/entity/get_me_entity.dart';

extension GetMeMapper on GetMeModel {
  GetMeEntity toEntity({required String message}) {
    return GetMeEntity(
      name: name ?? '',
      email: email ?? '',
      role: role ?? '',
      message: message,
    );
  }
}
