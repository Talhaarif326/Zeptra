import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/features/profile/data/datasource/profile_api_services.dart';
import 'package:frontend/features/splash/data/datasource/get_me_api_services.dart';
import 'package:frontend/features/splash/data/mapper/get_me_mapper.dart';
import 'package:frontend/features/splash/domain/entity/get_me_entity.dart';
import 'package:frontend/features/splash/domain/repository/get_me_repository.dart';

class GetMeRepositoryImpl extends GetMeRepository {
  final GetMeApiServices apiServices;
  GetMeRepositoryImpl({
    required this.apiServices,
    required ProfileApiServices profileApiServices,
  });

  @override
  Future<ApiResult<GetMeEntity>> getMe() {
    return apiSafeCall(() async {
      final response = await apiServices.getMe();
      if (response.data == null ||
          response.data!.email?.trim().isEmpty == true ||
          response.data!.name?.trim().isEmpty == true) {
        throw UnknownApiException(
          statusCode: response.statusCode,
          message: response.message,
        );
      }
      return response.data!.toEntity(message: response.message);
    });
  }
}
