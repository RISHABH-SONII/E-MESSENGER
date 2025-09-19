// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'last_time_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LastTimeUpdateResponse _$LastTimeUpdateResponseFromJson(
        Map<String, dynamic> json) =>
    LastTimeUpdateResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LastTimeUpdateResponseToJson(
        LastTimeUpdateResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      id: (json['id'] as num?)?.toInt(),
      last_visit_on: json['last_visit_on'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'id': instance.id,
      'last_visit_on': instance.last_visit_on,
    };
