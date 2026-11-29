// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tour_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TourResponseModel _$TourResponseModelFromJson(Map<String, dynamic> json) =>
    _TourResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => TourModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String,
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$TourResponseModelToJson(_TourResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'statusCode': instance.statusCode,
      'message': instance.message,
    };
