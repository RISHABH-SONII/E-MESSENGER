// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_send_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportSendResponse _$SupportSendResponseFromJson(Map<String, dynamic> json) =>
    SupportSendResponse(
      id: (json['id'] as num?)?.toInt(),
      student_id: json['student_id'] as String?,
      description: json['description'] as String?,
      status: (json['status'] as num?)?.toInt(),
      remark: json['remark'] as String?,
      added_date: json['added_date'] as String?,
    );

Map<String, dynamic> _$SupportSendResponseToJson(
        SupportSendResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student_id': instance.student_id,
      'description': instance.description,
      'status': instance.status,
      'remark': instance.remark,
      'added_date': instance.added_date,
    };
