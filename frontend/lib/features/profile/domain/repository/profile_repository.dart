import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/profile/domain/entity/profile_entity.dart';
import 'package:frontend/features/profile/domain/entity/update_password_entity.dart';

abstract class ProfileRepository {
  Future<ApiResult<ProfileEntity>> updateProfile({
    required String name,
    required String email,
  });

  Future<ApiResult<UpdatePasswordEntity>> updatePassword({
    required String currentPassword,
    required String password,
    required String confirmPassword,
  });
}
