import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/profile/domain/entity/profile_entity.dart';

abstract class ProfileRepository {
  Future<ApiResult<ProfileEntity>> updateProfile({
    required String name,
    required String email,
  });
}
