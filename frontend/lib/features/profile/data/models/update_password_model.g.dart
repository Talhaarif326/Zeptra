// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdatePasswordModel _$UpdatePasswordModelFromJson(Map<String, dynamic> json) =>
    _UpdatePasswordModel(
      token: json['token'] as String,
      user: UpdatePasswordUserModel.fromJson(
        json['user'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$UpdatePasswordModelToJson(
  _UpdatePasswordModel instance,
) => <String, dynamic>{'token': instance.token, 'user': instance.user};

_UpdatePasswordUserModel _$UpdatePasswordUserModelFromJson(
  Map<String, dynamic> json,
) => _UpdatePasswordUserModel(
  name: json['name'] as String,
  email: json['email'] as String,
);

Map<String, dynamic> _$UpdatePasswordUserModelToJson(
  _UpdatePasswordUserModel instance,
) => <String, dynamic>{'name': instance.name, 'email': instance.email};
