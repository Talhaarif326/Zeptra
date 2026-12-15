import 'package:frontend/features/auth/data/model/signup_request_model/signup_response_model.dart';
import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/params/auth_params.dart';

final signupRequest = SignupParams(
  name: 'talha',
  email: 'talha@example.com',
  password: 'password123',
  confirmPassword: 'password123',
);

final signupEntity = SignupEntity(
  message: 'signup Successful',
  name: 'talha',
  email: 'talha@example.com',
  token: 'test',
);

final signupDataModel = SignupDataModel(
  token: 'test',
  user: SignupUserModel(name: 'talha', email: 'talha@example.com'),
);
