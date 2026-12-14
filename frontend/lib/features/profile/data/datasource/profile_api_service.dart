import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/profile/data/models/profile_model.dart';
import 'package:frontend/features/profile/data/models/update_password_model.dart';

import 'package:retrofit/retrofit.dart';

part 'profile_api_service.g.dart';

@RestApi()
abstract class ProfileApiService {
  factory ProfileApiService(Dio dio, {String? baseUrl}) = _ProfileApiService;

  @PATCH("/users/update-current-user")
  Future<ApiResponse<ProfileModel>> updateProfile(
    @Body() Map<String, dynamic> body,
  );
  @PATCH("/users/update-password")
  Future<ApiResponse<UpdatePasswordModel>> updatePassword(
    @Body() Map<String, dynamic> body,
  );
}
