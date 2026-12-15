import 'package:frontend/features/auth/data/model/login_request_model/login_response_model.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';
import 'package:frontend/features/auth/domain/params/auth_params.dart';

final loginRequest = LoginParams(
  email: 'example@gmail.com',
  password: 'password123',
);

final loginDataModel = LoginDataModel(
  token: 'test',
  user: LoginUserModel(name: 'talha', email: 'talha@example.com'),
);

final loginEntity = LoginEntity(
  email: 'talha@example.com',
  message: 'Login successful',
  name: 'talha',
  token: 'test',
);
