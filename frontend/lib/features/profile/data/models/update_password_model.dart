import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_password_model.freezed.dart';
part 'update_password_model.g.dart';

@freezed
sealed class UpdatePasswordModel with _$UpdatePasswordModel {
  const factory UpdatePasswordModel({
    required String token,
    required User user,
  }) = _UpdatePasswordModel;

  factory UpdatePasswordModel.fromJson(Map<String, dynamic> json) =>
      _$UpdatePasswordModelFromJson(json);
}

@freezed
sealed class User with _$User {
  const factory User({required String name, required String email}) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
