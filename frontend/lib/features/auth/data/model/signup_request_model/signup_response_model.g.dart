// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignupResponseModel _$SignupResponseModelFromJson(Map<String, dynamic> json) =>
    _SignupResponseModel(
      status: json['status'] as String,
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      data: SignupDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignupResponseModelToJson(
  _SignupResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'statusCode': instance.statusCode,
  'message': instance.message,
  'data': instance.data,
};

_SignupDataModel _$SignupDataModelFromJson(Map<String, dynamic> json) =>
    _SignupDataModel(
      token: json['token'] as String,
      user: SignupUserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignupDataModelToJson(_SignupDataModel instance) =>
    <String, dynamic>{'token': instance.token, 'user': instance.user};

_SignupUserModel _$SignupUserModelFromJson(Map<String, dynamic> json) =>
    _SignupUserModel(
      name: json['name'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$SignupUserModelToJson(_SignupUserModel instance) =>
    <String, dynamic>{'name': instance.name, 'email': instance.email};
