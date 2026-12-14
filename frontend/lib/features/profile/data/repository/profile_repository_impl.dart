import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/core/storage/token_storage_service.dart';
import 'package:frontend/features/profile/data/datasource/profile_api_service.dart';
import 'package:frontend/features/profile/data/mapper/profile_mapper.dart';
import 'package:frontend/features/profile/data/mapper/update_password_mapper.dart';
import 'package:frontend/features/profile/domain/entity/profile_entity.dart';
import 'package:frontend/features/profile/domain/entity/update_password_entity.dart';
import 'package:frontend/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileApiService profileApiService;
  final TokenStorageService tokenStorageService;

  ProfileRepositoryImpl({
    required this.profileApiService,
    required this.tokenStorageService,
  });

  @override
  Future<ApiResult<ProfileEntity>> updateProfile({
    required String name,
    required String email,
  }) async {
    return apiSafeCall(() async {
      final response = await profileApiService.updateProfile({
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

  @override
  Future<ApiResult<UpdatePasswordEntity>> updatePassword({
    required String currentPassword,
    required String password,
    required String confirmPassword,
  }) {
    return apiSafeCall(() async {
      final response = await profileApiService.updatePassword({
        'currentPassword': currentPassword,
        'password': password,
        'confirmPassword': confirmPassword,
      });

      // Store the replacement token before reporting success so later requests use it.
      if (response.data?.token != null && response.data!.token.isNotEmpty) {
        final tokenResult = await tokenStorageService.writeAccessToken(
          response.data!.token,
        );
        if (tokenResult is ApiFailure) {
          throw tokenResult.error;
        }
      }
      return response.data!.toEntity(message: response.message);
    });
  }
}
