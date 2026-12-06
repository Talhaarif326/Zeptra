import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/splash/domain/entity/get_me_entity.dart';

abstract class GetMeRepository {
  Future<ApiResult<GetMeEntity>> getMe();
}
