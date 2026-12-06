import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/features/profile/data/datasource/profile_api_services.dart';
import 'package:frontend/features/profile/data/mapper/profile_mapper.dart';
import 'package:frontend/features/profile/domain/entity/profile_entity.dart';
import 'package:frontend/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileApiServices profileApiServices;

  ProfileRepositoryImpl({required this.profileApiServices});

  @override
  Future<ApiResult<ProfileEntity>> updateProfile({
    required String name,
    required String email,
  }) async {
    return apiSafeCall(() async {
      final response = await profileApiServices.updateProfile({
        'name': name,
        'email': email,
      });
      if (response.data == null ||
          response.data!.name?.trim().isEmpty == true ||
          response.data!.email?.trim().isEmpty == true) {
        throw UnknownApiException(
          statusCode: response.statusCode,
          message: response.message,
        );
      }
      return response.data!.toEntity(message: response.message);
    });
  }
}
