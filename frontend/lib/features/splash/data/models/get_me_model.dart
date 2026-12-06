import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_me_model.freezed.dart';
part 'get_me_model.g.dart';

@freezed
sealed class GetMeModel with _$GetMeModel {
  const factory GetMeModel({String? name, String? email, String? role}) =
      _GetMeModel;

  factory GetMeModel.fromJson(Map<String, dynamic> json) =>
      _$GetMeModelFromJson(json);
}
