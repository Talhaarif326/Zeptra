// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResetPasswordResponseModel _$ResetPasswordResponseModelFromJson(
  Map<String, dynamic> json,
) => _ResetPasswordResponseModel(
  token: json['token'] as String,
  user: ResetPasswordUserModel.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ResetPasswordResponseModelToJson(
  _ResetPasswordResponseModel instance,
) => <String, dynamic>{'token': instance.token, 'user': instance.user};

_ResetPasswordUserModel _$ResetPasswordUserModelFromJson(
  Map<String, dynamic> json,
) => _ResetPasswordUserModel(
  name: json['name'] as String,
  email: json['email'] as String,
);

Map<String, dynamic> _$ResetPasswordUserModelToJson(
  _ResetPasswordUserModel instance,
) => <String, dynamic>{'name': instance.name, 'email': instance.email};
