import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/core/storage/token_storage_sevice.dart';
import 'package:frontend/features/auth/data/datasource/signup_api_services.dart';
import 'package:frontend/features/auth/data/mapper/signup_mapper.dart';
import 'package:frontend/features/auth/data/model/signup_request_model.dart';
import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/repository/signup_repository.dart';
import 'package:frontend/features/auth/domain/usercases/signup_request_model.dart';

class SignupRepositoryImpl extends SignupRepository {
  final SignupApiServices apiServices;
  final TokenStorageService _tokenStorageService;

  SignupRepositoryImpl({
    required this.apiServices,
    required this._tokenStorageService,
  });

  @override
  Future<ApiResult<SignupEntity>> signup(SignupParams params) {
    final requestModel = SignupRequestModel(
      name: params.name,
      email: params.email,
      password: params.password,
      confirmPassword: params.confirmPassword,
    );
    return apiSafeCall(() async {
      final response = await apiServices.signup(requestModel);
      if (response.data.token.isNotEmpty) {
        final tokenResult = await _tokenStorageService.writeAccessToken(
          response.data.token,
        );
        if (tokenResult is ApiFailure) {
          throw tokenResult.error;
        }
      }
      return response.toEntity();
    });
  }
}
